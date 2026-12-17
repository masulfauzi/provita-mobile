import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/notification_badge.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Kerangka tab utama: Beranda, Mutasi, Profil (design.md §5.8). Notifikasi dan
/// tombol QRIS hanya ada bila flag-nya menyala. Urutan tab harus sama dengan
/// cabang di `appRoutes`.
class AppShell extends ConsumerWidget {
  const AppShell({required this.shell, super.key});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(featureFlagsProvider);
    final unread = ref.watch(unreadNotificationCountProvider);
    // Semua tab menampilkan saldo atau data pribadi: blokir screenshot.
    return SecureScreen(
      child: Scaffold(
        body: shell,
        bottomNavigationBar: ProvitaBottomNav(
          currentIndex: shell.currentIndex,
          onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
          onQrisTap: flags.qris ? () => context.push(AppRoutes.scan) : null,
          items: [
            const ProvitaNavItem(icon: Symbols.account_balance, label: 'Beranda'),
            const ProvitaNavItem(icon: Symbols.receipt_long, label: 'Mutasi'),
            if (flags.notifikasi)
              ProvitaNavItem(icon: Symbols.notifications, label: 'Notifikasi', showDot: unread > 0),
            const ProvitaNavItem(icon: Symbols.person, label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
