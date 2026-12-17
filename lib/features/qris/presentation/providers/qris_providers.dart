import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/security/biometric_service.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/features/qris/data/qris_repository_impl.dart';
import 'package:bank_provita/features/qris/data/sources/qris_mock_source.dart';
import 'package:bank_provita/features/qris/data/sources/qris_remote_source.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';
import 'package:bank_provita/features/qris/domain/qris_parser.dart';
import 'package:bank_provita/features/qris/domain/qris_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'qris_providers.g.dart';

@riverpod
QrisRepository qrisRepository(Ref ref) => QrisRepositoryImpl(
  ref.watch(envProvider).useMock
      ? QrisMockSource(
          ref.watch(mockServerProvider),
          currentUserId: () => ref.read(sessionProvider)?.nasabah.id,
        )
      : QrisRemoteSource(ref.watch(dioProvider)),
);

@riverpod
Future<List<SampleQr>> qrisSamples(Ref ref) => ref.watch(qrisRepositoryProvider).samples();

/// Hasil memindai satu kode.
sealed class ScanOutcome {
  const ScanOutcome();
}

class ScanValid extends ScanOutcome {
  const ScanValid(this.payload, this.merchant);
  final QrisPayload payload;
  final MerchantInfo merchant;
}

class ScanInvalid extends ScanOutcome {
  const ScanInvalid(this.reason);
  final String reason;
}

class ScanFailed extends ScanOutcome {
  const ScanFailed(this.failure);
  final Failure failure;
}

/// Validasi payload (lokal, lalu ke server/mock untuk cek merchant).
Future<ScanOutcome> evaluateQr(QrisRepository repo, String raw) async {
  final QrisPayload payload;
  try {
    payload = QrisParser.parse(raw);
  } on QrisFormatException catch (e) {
    return ScanInvalid(e.reason);
  }
  return switch (await repo.resolveMerchant(payload)) {
    Success(:final value) => ScanValid(payload, value),
    Err(:final failure) when failure.type == FailureType.invalidQr => ScanInvalid(failure.message),
    Err(:final failure) => ScanFailed(failure),
  };
}

enum QrisStep { nominal, review, pin, receipt }

class QrisPayState {
  const QrisPayState({
    required this.payload,
    required this.merchant,
    this.step = QrisStep.nominal,
    this.amount = 0,
    this.note = '',
    this.source,
    this.pin = '',
    this.processing = false,
    this.failure,
    this.errorTick = 0,
    this.receipt,
  });

  final QrisPayload payload;
  final MerchantInfo merchant;
  final QrisStep step;
  final int amount;
  final String note;
  final Rekening? source;
  final String pin;
  final bool processing;
  final Failure? failure;
  final int errorTick;
  final QrisReceipt? receipt;

  /// Nominal dikunci oleh QR dinamis.
  bool get amountLocked => payload.amount != null;

  QrisPayState copyWith({
    QrisStep? step,
    int? amount,
    String? note,
    Rekening? source,
    String? pin,
    bool? processing,
    Failure? failure,
    bool clearFailure = false,
    int? errorTick,
    QrisReceipt? receipt,
  }) => QrisPayState(
    payload: payload,
    merchant: merchant,
    step: step ?? this.step,
    amount: amount ?? this.amount,
    note: note ?? this.note,
    source: source ?? this.source,
    pin: pin ?? this.pin,
    processing: processing ?? this.processing,
    failure: clearFailure ? null : failure ?? this.failure,
    errorTick: errorTick ?? this.errorTick,
    receipt: receipt ?? this.receipt,
  );
}

/// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.
@riverpod
class QrisPayment extends _$QrisPayment {
  static const maxAmount = 10000000;

  @override
  QrisPayState build(ScanValid scan) {
    final amount = scan.payload.amount;
    return QrisPayState(
      payload: scan.payload,
      merchant: scan.merchant,
      amount: amount ?? 0,
      step: amount != null ? QrisStep.review : QrisStep.nominal,
    );
  }

  void setSource(Rekening rekening) => state = state.copyWith(source: rekening, clearFailure: true);

  void ensureSource(List<Rekening> list) {
    if (state.source != null) return;
    final payable = list.where((r) => r.bisaBayar).toList();
    if (payable.isNotEmpty) {
      state = state.copyWith(source: payable.firstWhere((r) => r.utama, orElse: () => payable.first));
    }
  }

  void setAmount(int value) {
    if (state.amountLocked) return;
    state = state.copyWith(amount: value.clamp(0, maxAmount), clearFailure: true);
  }

  void typeDigits(String digits) {
    if (state.amountLocked) return;
    final next = int.tryParse('${state.amount == 0 ? '' : state.amount}$digits') ?? state.amount;
    if (next <= maxAmount) setAmount(next);
  }

  void deleteDigit() {
    if (state.amountLocked) return;
    final s = state.amount.toString();
    setAmount(s.length <= 1 ? 0 : int.parse(s.substring(0, s.length - 1)));
  }

  void setNote(String note) => state = state.copyWith(note: note);

  void goTo(QrisStep step) => state = state.copyWith(step: step, pin: '', clearFailure: true);

  /// Langkah 1 → 2.
  bool submitAmount() {
    if (state.amount < 1000) {
      state = state.copyWith(failure: const Failure(FailureType.validation, 'Minimal pembayaran Rp 1.000'));
      return false;
    }
    goTo(QrisStep.review);
    return true;
  }

  void addPinDigit(String d) {
    if (state.processing || state.pin.length >= 6) return;
    state = state.copyWith(pin: state.pin + d, clearFailure: true);
    if (state.pin.length == 6) pay();
  }

  void deletePinDigit() {
    if (state.pin.isEmpty || state.processing) return;
    state = state.copyWith(pin: state.pin.substring(0, state.pin.length - 1));
  }

  Future<bool> canUseBiometric() async {
    if (ref.read(preferencesProvider).biometrikUntuk == null) return false;
    if (state.amount > await ref.read(qrisRepositoryProvider).biometricLimit()) return false;
    return await ref.read(biometricServiceProvider).isAvailable();
  }

  Future<void> payWithBiometric() async {
    final ok = await ref
        .read(biometricServiceProvider)
        .authenticate('Setujui pembayaran ke ${state.merchant.nama}');
    if (ok && ref.mounted) await pay(biometric: true);
  }

  Future<void> pay({bool biometric = false}) async {
    final source = state.source;
    if (source == null) {
      state = state.copyWith(failure: const Failure(FailureType.validation, 'Pilih sumber dana'));
      return;
    }
    state = state.copyWith(processing: true, clearFailure: true);
    final result = await ref
        .read(qrisRepositoryProvider)
        .pay(
          QrisPaymentRequest(
            payloadRaw: state.payload.raw,
            merchant: state.merchant,
            rekening: source,
            nominal: state.amount,
            catatan: state.note,
            pin: biometric ? null : state.pin,
            biometric: biometric,
          ),
        );
    if (!ref.mounted) return;
    switch (result) {
      case Success(:final value):
        state = state.copyWith(processing: false, receipt: value, step: QrisStep.receipt, pin: '');
        ref
          ..invalidate(rekeningListProvider)
          ..invalidate(transaksiTerakhirProvider)
          ..read(dataRevisionProvider.notifier).bump();
      case Err(:final failure):
        state = state.copyWith(processing: false, failure: failure, pin: '', errorTick: state.errorTick + 1);
    }
  }
}
