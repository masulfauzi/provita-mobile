import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/notifications/presentation/pages/notifications_page.dart';
import 'package:go_router/go_router.dart';

final notificationsRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.notifications, builder: (context, state) => const NotificationsPage()),
];
