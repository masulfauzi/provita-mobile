import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';
import 'package:bank_provita/features/auth/presentation/providers/auth_providers.dart';
import 'package:bank_provita/features/auth/presentation/providers/retry_lock.dart';
import 'package:clock/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'activation_controller.g.dart';

enum LangkahAktivasi { verifikasi, konfirmasi, data }

class ActivationState {
  const ActivationState({
    this.langkah = LangkahAktivasi.verifikasi,
    this.hasil,
    this.batasWaktu,
    this.loading = false,
    this.failure,
    this.fieldErrors = const {},
    this.lock,
  });

  final LangkahAktivasi langkah;
  final HasilCekAktivasi? hasil;

  /// Batas mengirim langkah 2, menurut jam perangkat.
  final DateTime? batasWaktu;
  final bool loading;
  final Failure? failure;
  final Map<String, String> fieldErrors;
  final RetryLock? lock;

  bool get terkunci => (lock?.sisaDetik ?? 0) > 0;
  bool get sudahAktivasi => failure?.kode == KodeError.sudahAktivasi;
  Duration get sisaWaktu {
    final sisa = batasWaktu?.difference(clock.now()) ?? Duration.zero;
    return sisa.isNegative ? Duration.zero : sisa;
  }
}

/// Aktivasi dua langkah. Token verifikasi hanya hidup di state ini.
@riverpod
class ActivationController extends _$ActivationController {
  static const _pesanHabis =
      'Waktu aktivasi 15 menit sudah habis. Ulangi verifikasi; isian data pribadi Anda masih ada.';

  static const _fieldKode = 'kode_aktivasi';

  @override
  ActivationState build() => const ActivationState();

  /// [kodeAktivasi] boleh kosong; kode tidak pernah disimpan di state.
  Future<void> cek({required String identitas, required String noRekening, String kodeAktivasi = ''}) async {
    if (state.loading || state.terkunci) return;
    final errors = {
      'identitas': ?Validators.wajib(identitas, 'NISN / No. nasabah'),
      'no_rekening': ?Validators.wajib(noRekening, 'Nomor rekening'),
      _fieldKode: ?Validators.kodeAktivasi(kodeAktivasi),
    };
    if (errors.isNotEmpty) {
      state = ActivationState(fieldErrors: errors);
      return;
    }
    state = const ActivationState(loading: true);
    final kode = normalisasiKode(kodeAktivasi);
    final result = await ref
        .read(authRepositoryProvider)
        .cekAktivasi(
          identitas: identitas.trim(),
          noRekening: noRekening.trim(),
          kodeAktivasi: kode.isEmpty ? null : kode,
        );
    if (!ref.mounted) return;
    state = switch (result) {
      Success(:final value) => ActivationState(
        langkah: LangkahAktivasi.konfirmasi,
        hasil: value,
        batasWaktu: clock.now().add(value.sisaWaktu),
      ),
      // Hanya kodenya yang perlu diisi: cukup tampil di bawah isian kode.
      Err(:final failure)
          when failure.fieldErrors.keys.every((f) => f == _fieldKode) && failure.fieldErrors.isNotEmpty =>
        ActivationState(fieldErrors: failure.fieldErrors),
      Err(:final failure) => ActivationState(
        failure: failure,
        fieldErrors: {_fieldKode: ?failure.fieldErrors[_fieldKode]},
        lock: _lock(failure),
      ),
    };
  }

  void ulangi() => state = const ActivationState();

  void lanjut() => state = ActivationState(
    langkah: LangkahAktivasi.data,
    hasil: state.hasil,
    batasWaktu: state.batasWaktu,
  );

  /// Dipanggil saat hitung mundur habis.
  void kedaluwarsa() {
    if (state.loading || state.hasil == null) return;
    state = const ActivationState(
      failure: Failure(FailureType.forbidden, _pesanHabis, kode: KodeError.verifikasiDiperlukan),
    );
  }

  /// Mengembalikan No. HP untuk login bila berhasil.
  Future<String?> kirim(AktivasiInput input) async {
    final hasil = state.hasil;
    if (state.loading || state.terkunci || hasil == null) return null;
    ActivationState tetap({bool loading = false, Failure? failure}) => ActivationState(
      langkah: LangkahAktivasi.data,
      hasil: hasil,
      batasWaktu: state.batasWaktu,
      loading: loading,
      failure: failure,
      fieldErrors: failure?.fieldErrors ?? const {},
      lock: failure == null ? null : _lock(failure),
    );

    state = tetap(loading: true);
    final result = await ref.read(authRepositoryProvider).aktivasi(token: hasil.token, input: input);
    if (!ref.mounted) return null;
    switch (result) {
      case Success(:final value):
        return value;
      // Token verifikasi ditolak: langkah 1 harus diulang.
      case Err(:final failure)
          when failure.kode == KodeError.verifikasiDiperlukan || failure.kode == KodeError.sudahAktivasi:
        state = ActivationState(failure: failure);
      case Err(:final failure):
        state = tetap(failure: failure);
    }
    return null;
  }

  static RetryLock? _lock(Failure failure) =>
      failure.retryAfter == null ? null : RetryLock(failure.retryAfter!);
}
