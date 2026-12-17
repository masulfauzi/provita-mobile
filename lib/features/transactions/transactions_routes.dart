import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/transactions/presentation/pages/transactions_page.dart';
import 'package:go_router/go_router.dart';

final transactionsRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.transactions,
    builder: (context, state) => TransactionsPage(
      initialRekeningId: state.uri.queryParameters['rekening'],
      bukaKoran: state.uri.queryParameters['koran'] == '1',
    ),
  ),
];
