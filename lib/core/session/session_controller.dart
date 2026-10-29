import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/logging/app_logger.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'package:bank_provita/core/entities/session.dart';

/// Sesi login aktif (`null` = belum login). Dibagi ke semua fitur lewat core.
final sessionProvider = NotifierProvider<SessionController, Session?>(SessionController.new);

/// Alasan logout terakhir, ditampilkan sekali di layar login.
final lastLogoutReasonProvider = NotifierProvider<LastLogoutReason, LogoutReason?>(LastLogoutReason.new);

class LastLogoutReason extends Notifier<LogoutReason?> {
  @override
  LogoutReason? build() => null;
  void set(LogoutReason? reason) => state = reason;
}

class SessionController extends Notifier<Session?> {
  @override
  Session? build() => null;

  bool get isLoggedIn => state != null;

  Future<void> start(Session session) async {
    await ref.read(secureStoreProvider).writeToken(session.token);
    ref.read(lastLogoutReasonProvider.notifier).set(null);
    state = session;
  }

  /// Mengakhiri sesi: cabut token di server (bila mode API), hapus token lokal.
  Future<void> end([LogoutReason reason = LogoutReason.manual]) async {
    if (state == null) return;
    final env = ref.read(envProvider);
    if (!env.useMock && reason != LogoutReason.unauthorized) {
      try {
        await ref.read(dioProvider).delete<void>('/auth/token');
      } on Object catch (e) {
        AppLogger.w('Gagal mencabut token di server', e);
      }
    }
    await ref.read(secureStoreProvider).deleteToken();
    ref.read(lastLogoutReasonProvider.notifier).set(reason);
    state = null;
  }
}
