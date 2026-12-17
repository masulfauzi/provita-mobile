import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/security/biometric_service.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/features/security/data/security_repository_impl.dart';
import 'package:bank_provita/features/security/data/sources/security_mock_source.dart';
import 'package:bank_provita/features/security/data/sources/security_remote_source.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';
import 'package:bank_provita/features/security/domain/security_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'security_providers.g.dart';

@riverpod
SecurityRepository securityRepository(Ref ref) => SecurityRepositoryImpl(
  ref.watch(envProvider).useMock
      ? SecurityMockSource(
          ref.watch(mockServerProvider),
          currentUserId: () => ref.read(sessionProvider)?.nasabah.id,
        )
      : SecurityRemoteSource(ref.watch(dioProvider)),
);

@riverpod
class SecurityOverviewController extends _$SecurityOverviewController {
  @override
  Future<SecurityOverview> build() async {
    ref.watch(dataRevisionProvider);
    return (await ref.watch(securityRepositoryProvider).getOverview()).getOrThrow();
  }

  Future<Result<void>> _mutate(Future<Result<void>> Function(SecurityRepository) action) async {
    final result = await action(ref.read(securityRepositoryProvider));
    if (result.isSuccess && ref.mounted) ref.invalidateSelf();
    return result;
  }

  Future<Result<void>> setLimit(int nominal) => _mutate((r) => r.setLimit(nominal));
  Future<Result<void>> revokeDevice(String id) => _mutate((r) => r.revokeDevice(id));
  Future<Result<void>> revokeOthers() => _mutate((r) => r.revokeOtherDevices());
}

/// Kunci biometrik untuk nasabah yang sedang login (disimpan di preferences).
@riverpod
class BiometricSetting extends _$BiometricSetting {
  @override
  bool build() {
    final id = ref.watch(sessionProvider.select((s) => s?.nasabah.id));
    return id != null && ref.watch(preferencesProvider).biometrikUntuk == id;
  }

  /// Mengaktifkan maupun mematikan butuh verifikasi biometrik, agar orang yang
  /// meminjam ponsel tidak bisa mengubahnya. Mengembalikan pesan error.
  Future<String?> set({required bool enabled}) async {
    final id = ref.read(sessionProvider)?.nasabah.id;
    if (id == null) return 'Sesi berakhir.';
    final bio = ref.read(biometricServiceProvider);
    final tersedia = await bio.isAvailable();
    if (enabled && !tersedia) return 'Daftarkan sidik jari atau wajah di pengaturan ponsel dulu.';
    if (tersedia && !await bio.authenticate('Ubah kunci biometrik Bank Provita')) {
      return 'Verifikasi biometrik dibatalkan.';
    }
    await ref.read(preferencesProvider).setBiometrikUntuk(enabled ? id : null);
    if (ref.mounted) state = enabled;
    return null;
  }
}

enum ChangePinStep { oldPin, newPin, confirm, done }

class ChangePinState {
  const ChangePinState({
    this.step = ChangePinStep.oldPin,
    this.input = '',
    this.oldPin = '',
    this.newPin = '',
    this.error,
    this.errorTick = 0,
    this.loading = false,
  });

  final ChangePinStep step;
  final String input;
  final String oldPin;
  final String newPin;
  final String? error;
  final int errorTick;
  final bool loading;

  ChangePinState copyWith({
    ChangePinStep? step,
    String? input,
    String? oldPin,
    String? newPin,
    String? error,
    bool clearError = false,
    int? errorTick,
    bool? loading,
  }) => ChangePinState(
    step: step ?? this.step,
    input: input ?? this.input,
    oldPin: oldPin ?? this.oldPin,
    newPin: newPin ?? this.newPin,
    error: clearError ? null : error ?? this.error,
    errorTick: errorTick ?? this.errorTick,
    loading: loading ?? this.loading,
  );
}

/// Ubah PIN 3 langkah: PIN lama → PIN baru → konfirmasi.
@riverpod
class ChangePinController extends _$ChangePinController {
  @override
  ChangePinState build() => const ChangePinState();

  void restart() => state = const ChangePinState();

  void addDigit(String d) {
    if (state.loading || state.input.length >= 6 || state.step == ChangePinStep.done) return;
    state = state.copyWith(input: state.input + d, clearError: true);
    if (state.input.length == 6) _submit();
  }

  void backspace() {
    if (state.input.isEmpty || state.loading) return;
    state = state.copyWith(input: state.input.substring(0, state.input.length - 1));
  }

  void _fail(String message) =>
      state = state.copyWith(input: '', error: message, errorTick: state.errorTick + 1, loading: false);

  Future<void> _submit() async {
    final pin = state.input;
    final repo = ref.read(securityRepositoryProvider);
    switch (state.step) {
      case ChangePinStep.oldPin:
        state = state.copyWith(loading: true);
        final result = await repo.verifyPin(pin);
        if (!ref.mounted) return;
        result.when(
          success: (_) =>
              state = state.copyWith(step: ChangePinStep.newPin, oldPin: pin, input: '', loading: false),
          failure: (f) => _fail(f.type == FailureType.wrongPin ? 'PIN lama salah.' : f.message),
        );
      case ChangePinStep.newPin:
        final weak = Validators.pinLemah(pin);
        if (weak != null) return _fail(weak);
        if (pin == state.oldPin) return _fail('PIN baru harus berbeda dari PIN lama.');
        state = state.copyWith(step: ChangePinStep.confirm, newPin: pin, input: '');
      case ChangePinStep.confirm:
        if (pin != state.newPin) {
          state = state.copyWith(step: ChangePinStep.newPin, newPin: '');
          return _fail('Konfirmasi tidak cocok. Masukkan PIN baru lagi.');
        }
        state = state.copyWith(loading: true);
        final result = await repo.changePin(oldPin: state.oldPin, newPin: pin);
        if (!ref.mounted) return;
        result.when(
          success: (_) {
            state = const ChangePinState(step: ChangePinStep.done);
            ref.invalidate(securityOverviewControllerProvider);
          },
          failure: (f) => _fail(f.message),
        );
      case ChangePinStep.done:
        break;
    }
  }
}
