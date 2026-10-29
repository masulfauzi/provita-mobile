import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

final homeRoutes = <RouteBase>[GoRoute(path: AppRoutes.home, builder: (context, state) => const HomePage())];
