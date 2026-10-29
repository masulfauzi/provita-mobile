import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/loans/presentation/pages/loans_page.dart';
import 'package:go_router/go_router.dart';

final loansRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.loans, builder: (context, state) => const LoansPage()),
];
