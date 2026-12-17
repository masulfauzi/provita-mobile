import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/notification_badge.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/home/presentation/providers/home_providers.dart';
import 'package:bank_provita/features/home/presentation/widgets/announcement_card.dart';
import 'package:bank_provita/features/home/presentation/widgets/home_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(rekeningListProvider)
      ..invalidate(transaksiTerakhirProvider)
      ..invalidate(pengumumanProvider);
    await Future.wait([
      ref.read(rekeningListProvider.future).catchError((_) => <Rekening>[]),
      ref.read(transaksiTerakhirProvider.future).catchError((_) => <Transaksi>[]),
    ]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nasabah = ref.watch(sessionProvider)?.nasabah;
    if (nasabah == null) return const SizedBox.shrink();
    final rekening = ref.watch(rekeningListProvider);
    final transaksi = ref.watch(transaksiTerakhirProvider);
    final hidden = ref.watch(saldoHiddenProvider);
    final flags = ref.watch(featureFlagsProvider);
    final pengumuman = flags.pengumuman ? ref.watch(pengumumanProvider).value : null;
    final unread = ref.watch(unreadNotificationCountProvider);

    // Rekening tertutup tetap terlihat di Profil dan Mutasi.
    final aktif = rekening.value?.where((r) => r.aktif).toList();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () => _refresh(ref),
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              const BrandHeader(),
              AppSpacing.gapSm,
              HomeHeader(
                nasabah: nasabah,
                unread: unread,
                onNotifications: flags.notifikasi ? () => context.go(AppRoutes.notifications) : null,
              ),
              AppSpacing.section,
              Padding(
                padding: AppSpacing.screen,
                child: SectionHeader(
                  title: 'Rekening',
                  uppercase: true,
                  trailing: aktif != null
                      ? StatusBadge(label: '${aktif.length} Rekening Aktif', tone: BadgeTone.brand)
                      : null,
                ),
              ),
              AppSpacing.gapGutter,
              switch (rekening) {
                AsyncData() when aktif!.isEmpty => const Padding(
                  padding: AppSpacing.screen,
                  child: ProvitaCard(
                    child: EmptyState(
                      icon: Symbols.account_balance_wallet,
                      title: 'Tidak Ada Rekening Aktif',
                      message: 'Hubungi teller Bank Mini untuk membuka rekening.',
                    ),
                  ),
                ),
                AsyncData() => AccountCarousel(
                  accounts: aktif!,
                  hidden: hidden,
                  onToggleHidden: ref.read(saldoHiddenProvider.notifier).toggle,
                  onDeposit: (_) => _showDepositInfo(context),
                  onDetail: (rek) => context.go('${AppRoutes.transactions}?rekening=${rek.id}'),
                ),
                AsyncError(:final error) => Padding(
                  padding: AppSpacing.screen,
                  child: ProvitaCard(
                    child: ErrorState(
                      error: error,
                      compact: true,
                      onRetry: () => ref.invalidate(rekeningListProvider),
                    ),
                  ),
                ),
                _ => const ShimmerCard(),
              },
              AppSpacing.gapMd,
              Padding(
                padding: AppSpacing.screen,
                child: ProvitaCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Akses Cepat'),
                      AppSpacing.gapGutter,
                      QuickActionGrid(items: _actions(context, flags)),
                    ],
                  ),
                ),
              ),
              AppSpacing.gapMd,
              if (pengumuman?.firstOrNull case final p?)
                Padding(
                  padding: AppSpacing.screen,
                  child: AnnouncementCard(pengumuman: p),
                ),
              AppSpacing.section,
              Padding(
                padding: AppSpacing.screen,
                child: SectionHeader(
                  title: 'Transaksi Terakhir',
                  onAction: () => context.go(AppRoutes.transactions),
                ),
              ),
              AppSpacing.gapSm,
              Padding(
                padding: AppSpacing.screen,
                child: ProvitaCard(
                  padding: EdgeInsets.zero,
                  child: switch (transaksi) {
                    AsyncData(:final value) when value.isEmpty => const EmptyState(
                      title: 'Belum Ada Transaksi',
                      message: 'Transaksi terbaru dari semua rekeningmu akan muncul di sini.',
                    ),
                    AsyncData(:final value) => Column(
                      children: [
                        for (final (i, t) in value.indexed) ...[
                          if (i > 0) const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                          TransactionTile(
                            transaksi: t,
                            compact: true,
                            onTap: () => context.go('${AppRoutes.transactions}?rekening=${t.rekeningId}'),
                          ),
                        ],
                      ],
                    ),
                    AsyncError(:final error) => ErrorState(
                      error: error,
                      compact: true,
                      onRetry: () => ref.invalidate(transaksiTerakhirProvider),
                    ),
                    _ => const ShimmerList(),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<QuickActionItem> _actions(BuildContext context, FeatureFlags flags) => [
    QuickActionItem(
      icon: Symbols.receipt_long,
      label: 'Mutasi',
      background: AppColors.infoSoft,
      onTap: () => context.go(AppRoutes.transactions),
    ),
    QuickActionItem(
      icon: Symbols.picture_as_pdf,
      label: 'Rek. Koran',
      onTap: () => context.go('${AppRoutes.transactions}?koran=1'),
    ),
    QuickActionItem(
      icon: Symbols.add_card,
      label: 'Cara Setor',
      background: AppColors.infoSoft,
      onTap: () => _showDepositInfo(context),
    ),
    QuickActionItem(
      icon: Symbols.shield_lock,
      label: 'Keamanan',
      onTap: () => context.push(AppRoutes.security),
    ),
    if (flags.qris)
      QuickActionItem(
        icon: Symbols.qr_code_scanner,
        label: 'Scan QRIS',
        onTap: () => context.push(AppRoutes.scan),
      ),
    if (flags.qrSaya)
      QuickActionItem(
        icon: Symbols.qr_code_2,
        label: 'QR Saya',
        background: AppColors.infoSoft,
        onTap: () => context.push(AppRoutes.qrReceive),
      ),
    if (flags.transfer)
      QuickActionItem(
        icon: Symbols.send_money,
        label: 'Transfer',
        comingSoon: true,
        onTap: () => context.push(AppRoutes.comingSoonFor('Transfer')),
      ),
    if (flags.pinjamAlat)
      QuickActionItem(
        icon: Symbols.construction,
        label: 'Pinjam Alat',
        comingSoon: true,
        onTap: () => context.push(AppRoutes.comingSoonFor('Pinjam Alat Praktik')),
      ),
    if (flags.pinjaman)
      QuickActionItem(
        icon: Symbols.handshake,
        label: 'Pinjaman',
        comingSoon: true,
        onTap: () => context.push(AppRoutes.loans),
      ),
  ];

  void _showDepositInfo(BuildContext context) => showProvitaBottomSheet<void>(
    context: context,
    title: 'Cara Setor Tunai',
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Setoran tunai dilayani teller Bank Mini SMKN 2 Semarang, belum bisa lewat aplikasi.',
          style: AppTypography.bodyMd,
        ),
        AppSpacing.gapMd,
        const _InfoRow(icon: Symbols.badge, text: 'Bawa buku tabungan dan kartu pelajar / kartu pegawai'),
        const _InfoRow(
          icon: Symbols.receipt_long,
          text: 'Setelah dicatat teller, setoran terlihat di Mutasi. Tarik layar ke bawah untuk memperbarui.',
        ),
        AppSpacing.gapMd,
        PrimaryButton(label: 'Saya Mengerti', onPressed: () => Navigator.of(context).pop()),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        AppSpacing.gapSm,
        Expanded(
          child: Text(text, style: AppTypography.bodyMd.copyWith(color: AppColors.ink)),
        ),
      ],
    ),
  );
}
