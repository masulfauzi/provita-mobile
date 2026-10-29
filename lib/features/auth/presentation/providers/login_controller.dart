import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/security/biometric_service.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/features/auth/presentation/providers/auth_providers.dart';
import 'package:clock/clock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

class LoginState {
  const LoginState({
    this.peran = Peran.siswa,
    this.nomorInduk = '',
    this.savedAccount,
    this.pin = '',
    this.loading = false,
    this.error,
    this.errorTick = 0,
    this.failedAttempts = 0,
    this.lockedUntil,
    this.biometricReady = false,
  });

  final Peran peran;
  final String nomorInduk;
  final SavedAccount? savedAccount;
  final String pin;
  final bool loading;
  final String? error;

  /// Naik setiap error PIN agar animasi getar diputar ulang.
  final int errorTick;
  final int failedAttempts;
  final DateTime? lockedUntil;

  /// Biometrik tersedia, diaktifkan, dan ada akun tersimpan.
  final bool biometricReady;

  bool get isLocked => lockedUntil != null && clock.now().isBefore(lockedUntil!);
  Duration get lockRemaining => isLocked ? lockedUntil!.difference(clock.now()) : Duration.zero;

  String get effectiveNomor => savedAccount?.nomorInduk ?? nomorInduk;

  LoginState copyWith({
    Peran? peran,
    String? nomorInduk,
    SavedAccount? savedAccount,
    bool clearSaved = false,
    String? pin,
    bool? loading,
    String? error,
    bool clearError = false,
    int? errorTick,
    int? failedAttempts,
    DateTime? lockedUntil,
    bool clearLock = false,
    bool? biometricReady,
  }) => LoginState(
    peran: peran ?? this.peran,
    nomorInduk: nomorInduk ?? this.nomorInduk,
    savedAccount: clearSaved ? null : savedAccount ?? this.savedAccount,
    pin: pin ?? this.pin,
    loading: loading ?? this.loading,
    error: clearError ? null : error ?? this.error,
    errorTick: errorTick ?? this.errorTick,
    failedAttempts: failedAttempts ?? this.failedAttempts,
    lockedUntil: clearLock ? null : lockedUntil ?? this.lockedUntil,
    biometricReady: biometricReady ?? this.biometricReady,
  );
}

@riverpod
class LoginController extends _$LoginController {
  static const maxAttempts = 3;
  static const lockDuration = Duration(seconds: 30);

  @override
  LoginState build() {
    Future.microtask(_init);
    return const LoginState();
  }

  Future<void> _init() async {
    final saved = await ref.read(authRepositoryProvider).savedAccount();
    if (!ref.mounted || saved == null) return;
    state = state.copyWith(savedAccount: saved, peran: saved.peran);
    final bio =
        ref.read(preferencesProvider).biometricEnabled &&
        await ref.read(biometricServiceProvider).isAvailable();
    if (ref.mounted) state = state.copyWith(biometricReady: bio);
  }

  void setPeran(Peran peran) {
    if (state.savedAccount != null && state.savedAccount!.peran != peran) {
      state = state.copyWith(clearSaved: true, biometricReady: false);
    }
    state = state.copyWith(peran: peran, pin: '', clearError: true);
  }

  void setNomor(String value) => state = state.copyWith(nomorInduk: value.trim(), clearError: true);

  /// "Ganti Akun": sembunyikan akun tersimpan dan isi nomor baru.
  void switchAccount() => state = state.copyWith(
    clearSaved: true,
    nomorInduk: '',
    pin: '',
    biometricReady: false,
    clearError: true,
  );

  void addDigit(String digit) {
    if (state.loading || state.isLocked || state.pin.length >= 6) return;
    if (state.lockedUntil != null) {
      state = state.copyWith(clearLock: true);
    }
    state = state.copyWith(pin: state.pin + digit, clearError: true);
    if (state.pin.length == 6) submit();
  }

  void backspace() {
    if (state.pin.isEmpty || state.loading) return;
    state = state.copyWith(pin: state.pin.substring(0, state.pin.length - 1));
  }

  Future<void> submit() async {
    final nomorError = Validators.nomorInduk(state.effectiveNomor);
    if (nomorError != null) {
      state = state.copyWith(pin: '', error: nomorError, errorTick: state.errorTick + 1);
      return;
    }
    state = state.copyWith(loading: true, clearError: true);
    final result = await ref
        .read(authRepositoryProvider)
        .login(nomorInduk: state.effectiveNomor, pin: state.pin, peran: state.peran);
    if (!ref.mounted) return;
    await _handle(result);
  }

  Future<void> loginWithBiometric() async {
    final saved = state.savedAccount;
    if (saved == null || state.loading) return;
    final ok = await ref
        .read(biometricServiceProvider)
        .authenticate('Masuk ke Bank Provita sebagai ${saved.nama}');
    if (!ok || !ref.mounted) return;
    state = state.copyWith(loading: true, clearError: true);
    final result = await ref.read(authRepositoryProvider).loginWithBiometric(saved);
    if (!ref.mounted) return;
    await _handle(result);
  }

  Future<void> _handle(Result<Session> result) async {
    switch (result) {
      case Success(:final value):
        final n = value.nasabah;
        await ref
            .read(authRepositoryProvider)
            .saveAccount(
              SavedAccount(nomorInduk: n.nomorInduk, nama: n.nama, peran: n.peran, kelas: n.kelas),
            );
        state = const LoginState();
        await ref.read(sessionProvider.notifier).start(value);
      case Err(:final failure) when failure.type == FailureType.wrongPin:
        final attempts = state.failedAttempts + 1;
        final locked = attempts >= maxAttempts;
        state = state.copyWith(
          loading: false,
          pin: '',
          errorTick: state.errorTick + 1,
          failedAttempts: locked ? 0 : attempts,
          lockedUntil: locked ? clock.now().add(lockDuration) : null,
          error: locked
              ? 'PIN salah $maxAttempts kali. Coba lagi dalam ${lockDuration.inSeconds} detik.'
              : Failure.wrongPin(sisaPercobaan: maxAttempts - attempts).message,
        );
      case Err(:final failure):
        state = state.copyWith(
          loading: false,
          pin: '',
          error: failure.message,
          errorTick: state.errorTick + 1,
        );
    }
  }
}
