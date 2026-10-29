import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/notification_badge.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Kerangka tab utama: Beranda, Riwayat, [QRIS], Notifikasi, Profil.
class AppShell extends ConsumerWidget {
  const AppShell({required this.shell, super.key});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(unreadNotificationCountProvider);
    return Scaffold(
      body: shell,
      bottomNavigationBar: ProvitaBottomNav(
        currentIndex: shell.currentIndex,
        onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        onQrisTap: () => context.push(AppRoutes.scan),
        items: [
          const ProvitaNavItem(icon: Symbols.account_balance, label: 'Beranda'),
          const ProvitaNavItem(icon: Symbols.receipt_long, label: 'Riwayat'),
          ProvitaNavItem(icon: Symbols.notifications, label: 'Notifikasi', showDot: unread > 0),
          const ProvitaNavItem(icon: Symbols.person, label: 'Profil'),
        ],
      ),
    );
  }
}
