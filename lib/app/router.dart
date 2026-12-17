import 'package:bank_provita/app/dev/component_gallery_page.dart';
import 'package:bank_provita/app/shell.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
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
import 'package:flutter/foundation.dart';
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
    ..listen(appLockProvider, (_, _) => refresh.value++)
    ..listen(onboardingDoneProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);
  final env = ref.read(envProvider);
  final flags = ref.read(featureFlagsProvider);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    refreshListenable: refresh,
    debugLogDiagnostics: kDebugMode && !env.isProd,
    redirect: (context, state) => resolveRedirect(
      location: state.matchedLocation,
      uri: state.uri,
      loggedIn: ref.read(sessionProvider) != null,
      locked: ref.read(appLockProvider) != null,
      onboarded: ref.read(onboardingDoneProvider),
      logoutReason: ref.read(lastLogoutReasonProvider),
    ),
    routes: appRoutes(flags: flags, devGallery: env.enableDevPanel),
    errorBuilder: (context, state) => const NotFoundPage(),
  );
});

/// Semua route. Fitur yang flag-nya mati tidak didaftarkan sama sekali, jadi
/// deep link ke sana berakhir di [NotFoundPage].
List<RouteBase> appRoutes({required FeatureFlags flags, bool devGallery = false}) => [
  ...onboardingRoutes,
  ...authRoutes,
  GoRoute(
    path: AppRoutes.lock,
    pageBuilder: (context, state) => const NoTransitionPage(child: ColoredBox(color: AppColors.canvas)),
  ),
  StatefulShellRoute.indexedStack(
    builder: (context, state, shell) => AppShell(shell: shell),
    branches: [
      StatefulShellBranch(routes: homeRoutes),
      StatefulShellBranch(routes: transactionsRoutes),
      if (flags.notifikasi) StatefulShellBranch(routes: notificationsRoutes),
      StatefulShellBranch(routes: profileTabRoutes),
    ],
  ),
  ...profileRoutes,
  ...securityRoutes,
  if (flags.pin) ...changePinRoutes,
  if (flags.qris) ...qrisRoutes,
  if (flags.qrSaya) ...qrReceiveRoutes,
  if (flags.pinjaman) ...loansRoutes,
  if (flags.segeraHadir)
    GoRoute(
      path: AppRoutes.comingSoon,
      builder: (context, state) => ComingSoonPage(title: state.uri.queryParameters['judul'] ?? 'Layanan'),
    ),
  if (devGallery)
    GoRoute(path: AppRoutes.devGallery, builder: (context, state) => const ComponentGalleryPage()),
];

/// Aturan redirect (dipisah agar mudah diuji):
/// - terkunci → /terkunci (dengan `from`), apa pun tujuannya
/// - belum onboarding → /onboarding
/// - belum login → /login (dengan `from` agar kembali ke tujuan semula)
/// - sudah login tapi di halaman publik / kunci → tujuan `from` atau /beranda
String? resolveRedirect({
  required String location,
  required Uri uri,
  required bool loggedIn,
  required bool onboarded,
  bool locked = false,
  LogoutReason? logoutReason,
}) {
  if (location == AppRoutes.splash) return null;
  final isPublic = AppRoutes.public.contains(location);
  final isLock = location == AppRoutes.lock;

  String dengan(String path, String? tujuan) =>
      Uri(path: path, queryParameters: tujuan == null ? null : {'from': tujuan}).toString();
  final from = isPublic || isLock ? _tujuan(uri) : _lokasi(uri);

  if (locked) return isLock ? null : dengan(AppRoutes.lock, from);

  if (!loggedIn) {
    if (!onboarded) return location == AppRoutes.onboarding ? null : AppRoutes.onboarding;
    if (location == AppRoutes.onboarding) return AppRoutes.login;
    if (isPublic) return null;
    return dengan(AppRoutes.login, logoutReason == LogoutReason.manual ? null : from);
  }

  return isPublic || isLock ? from ?? AppRoutes.home : null;
}

/// Deep link datang lengkap dengan skema (`bankprovita://app/profil`); yang
/// disimpan sebagai tujuan hanya path dan query-nya.
String _lokasi(Uri uri) => Uri(path: uri.path, query: uri.hasQuery ? uri.query : null).toString();

/// `from` yang aman: path di dalam aplikasi dan bukan halaman publik/kunci.
String? _tujuan(Uri uri) {
  final from = uri.queryParameters['from'];
  if (from == null || !from.startsWith('/')) return null;
  final path = Uri.tryParse(from)?.path;
  return path == null || AppRoutes.public.contains(path) || path == AppRoutes.lock ? null : from;
}
