import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/features/auth/presentation/providers/auth_providers.dart';
import 'package:bank_provita/features/auth/presentation/providers/retry_lock.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_controller.g.dart';

class LoginState {
  const LoginState({this.loading = false, this.failure, this.fieldErrors = const {}, this.lock});

  final bool loading;
  final Failure? failure;

  /// Isian yang belum benar sebelum dikirim.
  final Map<String, String> fieldErrors;
  final RetryLock? lock;

  bool get terkunci => (lock?.sisaDetik ?? 0) > 0;
}

/// No. HP dan pesan yang dibawa ke layar login setelah aktivasi.
class LoginPrefill {
  const LoginPrefill({required this.noHp, required this.pesan});
  final String noHp;
  final String pesan;
}

@Riverpod(keepAlive: true)
class LoginPrefillController extends _$LoginPrefillController {
  @override
  LoginPrefill? build() => null;
  void set(LoginPrefill? value) => state = value;
}

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() => const LoginState();

  Future<void> submit({required String noHp, required String password}) async {
    if (state.loading || state.terkunci) return;
    final errors = {
      'no_hp': ?Validators.noHp(noHp),
      if (password.isEmpty) 'password': 'Password wajib diisi.',
    };
    if (errors.isNotEmpty) {
      state = LoginState(fieldErrors: errors);
      return;
    }
    state = const LoginState(loading: true);
    final result = await ref
        .read(authRepositoryProvider)
        .login(noHp: normalisasiHp(noHp), password: password);
    if (!ref.mounted) return;
    switch (result) {
      case Success(:final value):
        await ref.read(sessionProvider.notifier).start(value);
        if (ref.mounted) state = const LoginState();
      case Err(:final failure):
        state = LoginState(
          failure: failure,
          lock: failure.retryAfter == null ? null : RetryLock(failure.retryAfter!),
        );
    }
  }

  void hapusError() {
    if (!state.loading && !state.terkunci && (state.failure != null || state.fieldErrors.isNotEmpty)) {
      state = const LoginState();
    }
  }
}
