import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:bank_provita/features/onboarding/presentation/pages/splash_page.dart';
import 'package:go_router/go_router.dart';

final onboardingRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.splash, builder: (context, state) => const SplashPage()),
  GoRoute(path: AppRoutes.onboarding, builder: (context, state) => const OnboardingPage()),
];
