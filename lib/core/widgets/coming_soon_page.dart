import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/buttons.dart';
import 'package:bank_provita/core/widgets/provita_card.dart';
import 'package:bank_provita/core/widgets/states.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Halaman generik untuk layanan yang belum tersedia.
class ComingSoonPage extends StatelessWidget {
  const new({required this.title, super.key});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TintedIcon(
                icon: Symbols.construction,
                size: 96,
                iconSize: 48,
                background: AppColors.warningSoft,
                foreground: AppColors.warningInk,
              ),
              AppSpacing.gapLg,
              const Text('Segera Hadir', style: AppTypography.headlineMd),
              AppSpacing.gapSm,
              Text(
                'Layanan $title belum tersedia.',
                style: AppTypography.bodyMd,
                textAlign: TextAlign.center,
              ),
              AppSpacing.gapLg,
              PrimaryButton(label: 'Kembali', onPressed: () => context.pop(), expanded: false),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tujuan yang tidak ada, atau fitur yang dimatikan di rilis ini.
class NotFoundPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          child: EmptyState(
            key: const ValueKey('not-found'),
            icon: Symbols.search_off,
            title: 'Halaman Tidak Ditemukan',
            message: 'Tautan yang Anda buka tidak tersedia di aplikasi ini.',
            actionLabel: 'Ke Beranda',
            onAction: () => context.go(AppRoutes.home),
          ),
        ),
      ),
    ),
  );
}
