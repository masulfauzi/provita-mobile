import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/features/qr_receive/presentation/pages/qr_receive_page.dart';
import 'package:go_router/go_router.dart';

final qrReceiveRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.qrReceive, builder: (context, state) => const QrReceivePage()),
];
