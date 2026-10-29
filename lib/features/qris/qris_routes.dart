import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/qris/presentation/pages/qris_pay_page.dart';
import 'package:bank_provita/features/qris/presentation/pages/scan_page.dart';
import 'package:bank_provita/features/qris/presentation/providers/qris_providers.dart';
import 'package:go_router/go_router.dart';

final qrisRoutes = <RouteBase>[
  GoRoute(path: AppRoutes.scan, builder: (context, state) => const ScanPage()),
  GoRoute(
    path: AppRoutes.qrisPay,
    builder: (context, state) {
      final scan = state.extra;
      if (scan is! ScanValid) return const ComingSoonPage(title: 'Pindai QRIS terlebih dahulu');
      return QrisPayPage(scan: scan);
    },
  ),
];
