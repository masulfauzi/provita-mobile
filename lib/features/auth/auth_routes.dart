import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/auth/presentation/pages/activation_page.dart';
import 'package:bank_provita/features/auth/presentation/pages/login_page.dart';
import 'package:go_router/go_router.dart';

final authRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.login, builder: (context, state) => const LoginPage()),
  GoRoute(path: AppRoutes.activation, builder: (context, state) => const ActivationPage()),
];
