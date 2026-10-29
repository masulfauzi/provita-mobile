import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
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
    final pengumuman = ref.watch(pengumumanProvider);
    final hidden = ref.watch(saldoHiddenProvider);
    final flags = ref.watch(featureFlagsProvider);
    final unread = ref.watch(unreadNotificationCountProvider);

    // Saldo tampil di sini: blokir screenshot (Android FLAG_SECURE).
    return SecureScreen(
      child: Scaffold(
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
                  onNotifications: () => context.go(AppRoutes.notifications),
                ),
                AppSpacing.section,
                Padding(
                  padding: AppSpacing.screen,
                  child: SectionHeader(
                    title: 'Kartu Rekening',
                    uppercase: true,
                    trailing: rekening.hasValue
                        ? StatusBadge(
                            label: '${rekening.value!.length} Rekening Aktif',
                            tone: BadgeTone.brand,
                          )
                        : null,
                  ),
                ),
                AppSpacing.gapGutter,
                switch (rekening) {
                  AsyncData(:final value) => AccountCarousel(
                    accounts: value,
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
                        SectionHeader(
                          title: nasabah.peran == Peran.siswa ? 'Layanan Siswa' : 'Layanan Nasabah',
                          trailing: const StatusBadge(label: 'Akses Cepat', tone: BadgeTone.neutral),
                        ),
                        AppSpacing.gapGutter,
                        QuickActionGrid(items: _actions(context, flags, rekening.value ?? const [])),
                      ],
                    ),
                  ),
                ),
                AppSpacing.gapMd,
                if (pengumuman case AsyncData(:final value) when value.isNotEmpty)
                  Padding(
                    padding: AppSpacing.screen,
                    child: AnnouncementCard(pengumuman: value.first),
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
      ),
    );
  }

  List<QuickActionItem> _actions(BuildContext context, FeatureFlags flags, List<Rekening> rekening) {
    final berjangka = rekening.where((r) => r.jenis == JenisRekening.berjangka).firstOrNull;
    return [
      QuickActionItem(
        icon: Symbols.qr_code_scanner,
        label: 'Scan QRIS',
        sublabel: '& Toko',
        badge: 'Kantin',
        background: AppColors.secondaryContainer,
        foreground: AppColors.darkEmerald,
        onTap: () => context.push(AppRoutes.scan),
      ),
      QuickActionItem(
        icon: Symbols.qr_code_2,
        label: 'QR Saya',
        sublabel: 'Terima Saldo',
        background: AppColors.indigoTint,
        foreground: AppColors.indigo,
        onTap: () => context.push(AppRoutes.qrReceive),
      ),
      QuickActionItem(
        icon: Symbols.send_money,
        label: 'Transfer',
        sublabel: 'Sesama Siswa',
        comingSoon: flags.transfer == FeatureState.comingSoon,
        onTap: () => context.push(AppRoutes.comingSoonFor('Transfer')),
      ),
      QuickActionItem(
        icon: Symbols.receipt_long,
        label: 'Mutasi',
        sublabel: 'Riwayat Buku',
        background: AppColors.indigoTint,
        foreground: AppColors.indigo,
        onTap: () => context.go(AppRoutes.transactions),
      ),
      QuickActionItem(
        icon: Symbols.school,
        label: 'Tab. Didik',
        sublabel: 'SPP & Wajib',
        onTap: () => context.go(
          berjangka == null ? AppRoutes.transactions : '${AppRoutes.transactions}?rekening=${berjangka.id}',
        ),
      ),
      QuickActionItem(
        icon: Symbols.construction,
        label: 'Pinjam Alat',
        sublabel: 'Praktik Lab',
        comingSoon: flags.pinjamAlat == FeatureState.comingSoon,
        onTap: () => context.push(AppRoutes.comingSoonFor('Pinjam Alat Praktik')),
      ),
      QuickActionItem(
        icon: Symbols.shield_lock,
        label: 'Keamanan',
        sublabel: 'PIN & Limit',
        background: AppColors.amberTint,
        foreground: AppColors.tertiary,
        onTap: () => context.push(AppRoutes.security),
      ),
      if (flags.loans != FeatureState.disabled)
        QuickActionItem(
          icon: Symbols.handshake,
          label: 'Pinjaman',
          sublabel: 'Guru & Staf',
          comingSoon: flags.loans == FeatureState.comingSoon,
          onTap: () => context.push(AppRoutes.loans),
        ),
    ];
  }

  void _showDepositInfo(BuildContext context) => showProvitaBottomSheet<void>(
    context: context,
    title: 'Setor Tunai di Kasir',
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Setoran tunai dilayani di Kasir Bank Mini SMKN 2 Semarang (Ruang Lab Akuntansi).',
          style: AppTypography.bodyMd,
        ),
        AppSpacing.gapMd,
        const _InfoRow(icon: Symbols.schedule, text: 'Senin–Jumat, 07.30 – 15.00 WIB'),
        const _InfoRow(icon: Symbols.badge, text: 'Bawa kartu pelajar / kartu pegawai'),
        const _InfoRow(
          icon: Symbols.notifications_active,
          text: 'Notifikasi setoran masuk otomatis ke aplikasi',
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
        Icon(icon, size: 20, color: AppColors.deepTeal),
        AppSpacing.gapSm,
        Expanded(
          child: Text(text, style: AppTypography.bodyMd.copyWith(color: AppColors.slate900)),
        ),
      ],
    ),
  );
}
