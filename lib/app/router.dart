import 'package:bank_provita/app/dev/component_gallery_page.dart';
import 'package:bank_provita/app/shell.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/auth/auth_routes.dart';
import 'package:bank_provita/features/home/home_routes.dart';
import 'package:bank_provita/features/loans/loans_routes.dart';
import 'package:bank_provita/features/notifications/notifications_routes.dart';
import 'package:bank_provita/features/onboarding/onboarding_routes.dart';
import 'package:bank_provita/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:bank_provita/features/profile/profile_routes.dart';
import 'package:bank_provita/features/qr_receive/qr_receive_routes.dart';
import 'package:bank_provita/features/qris/qris_routes.dart';
import 'package:bank_provita/features/security/security_routes.dart';
import 'package:bank_provita/features/transactions/transactions_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Menggabungkan route dari semua fitur. Satu-satunya tempat yang boleh
/// meng-import banyak fitur sekaligus.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(sessionProvider, (_, _) => refresh.value++)
    ..listen(onboardingDoneProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);
  final env = ref.read(envProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    debugLogDiagnostics: !env.isProd,
    redirect: (context, state) => resolveRedirect(
      location: state.matchedLocation,
      uri: state.uri,
      loggedIn: ref.read(sessionProvider) != null,
      onboarded: ref.read(onboardingDoneProvider),
      logoutReason: ref.read(lastLogoutReasonProvider),
    ),
    routes: [
      ...onboardingRoutes,
      ...authRoutes,
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: homeRoutes),
          StatefulShellBranch(routes: transactionsRoutes),
          StatefulShellBranch(routes: notificationsRoutes),
          StatefulShellBranch(routes: profileRoutes),
        ],
      ),
      ...qrisRoutes,
      ...qrReceiveRoutes,
      ...securityRoutes,
      ...loansRoutes,
      GoRoute(
        path: AppRoutes.comingSoon,
        builder: (context, state) => ComingSoonPage(title: state.uri.queryParameters['judul'] ?? 'Layanan'),
      ),
      if (env.enableDevPanel)
        GoRoute(path: AppRoutes.devGallery, builder: (context, state) => const ComponentGalleryPage()),
    ],
    errorBuilder: (context, state) => const ComingSoonPage(title: 'Halaman tidak ditemukan'),
  );
});

/// Aturan redirect (dipisah agar mudah diuji):
/// - belum onboarding → /onboarding
/// - belum login → /login (dengan `from` agar kembali ke tujuan semula)
/// - sudah login tapi di halaman publik → tujuan `from` atau /beranda
String? resolveRedirect({
  required String location,
  required Uri uri,
  required bool loggedIn,
  required bool onboarded,
  LogoutReason? logoutReason,
}) {
  if (location == AppRoutes.splash) return null;
  final isPublic = AppRoutes.public.contains(location);

  if (!loggedIn) {
    if (!onboarded) return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
    if (location == AppRoutes.onboarding) return AppRoutes.login;
    if (isPublic) return null;
    final keepTarget = logoutReason != LogoutReason.manual;
    return keepTarget
        ? Uri(path: AppRoutes.login, queryParameters: {'from': uri.toString()}).toString()
        : AppRoutes.login;
  }

  if (isPublic) {
    final from = uri.queryParameters['from'];
    return from != null && from.startsWith('/') && !from.startsWith(AppRoutes.login) ? from : AppRoutes.home;
  }
  return null;
}
