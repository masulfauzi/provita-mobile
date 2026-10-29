import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/profile/presentation/pages/profile_page.dart';
import 'package:go_router/go_router.dart';

final profileRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.profile, builder: (context, state) => const ProfilePage()),
];
