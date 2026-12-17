import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/security/presentation/pages/change_pin_page.dart';
import 'package:bank_provita/features/security/presentation/pages/security_page.dart';
import 'package:go_router/go_router.dart';

final securityRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.security, builder: (context, state) => const SecurityPage()),
];

/// Hanya untuk simulasi (`FeatureFlags.pin`).
final changePinRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.changePin, builder: (context, state) => const ChangePinPage()),
];
