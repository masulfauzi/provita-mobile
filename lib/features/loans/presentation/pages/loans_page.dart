import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';
import 'package:bank_provita/features/loans/presentation/providers/loans_providers.dart';
import 'package:bank_provita/features/loans/presentation/widgets/loan_simulator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:url_launcher/url_launcher.dart';

class LoansPage extends ConsumerWidget {
  const LoansPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flag = ref.watch(featureFlagsProvider).loans;
    final peran = ref.watch(sessionProvider)?.nasabah.peran ?? Peran.siswa;
    final settings = ref.watch(loanSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pinjaman Bank Provita'),
            Text('Kredit & Bantuan Finansial SMKN 2', style: AppTypography.bodySm),
          ],
        ),
      ),
      body: flag == FeatureState.disabled
          ? const EmptyState(
              icon: Symbols.block,
              title: 'Fitur Tidak Tersedia',
              message: 'Layanan pinjaman sedang dinonaktifkan oleh pengelola Bank Mini.',
            )
          : switch (settings) {
              AsyncData(:final value) => _Content(settings: value, peran: peran),
              AsyncError(:final error) => ErrorState(
                error: error,
                onRetry: () => ref.invalidate(loanSettingsProvider),
              ),
              _ => const Center(child: CircularProgressIndicator()),
            },
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.settings, required this.peran});
  final LoanSettings settings;
  final Peran peran;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notify = ref.watch(loansNotifyProvider);
    final isGuru = peran == Peran.guru;
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.xl),
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: const BoxDecoration(gradient: AppColors.saldoGradient, borderRadius: AppRadius.brXl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  StatusBadge(label: 'Guru & Staf', tone: BadgeTone.warning, icon: Symbols.lock),
                  Spacer(),
                  Icon(Symbols.auto_awesome, color: AppColors.warning),
                ],
              ),
              AppSpacing.gapMd,
              Text(
                'Segera Hadir di Bank Provita',
                style: AppTypography.headlineMd.copyWith(color: AppColors.white),
              ),
              Text(
                'Pinjaman Khusus Pendidik & Tenaga Kependidikan',
                style: AppTypography.labelMd.copyWith(color: AppColors.primarySoftStrong),
              ),
              AppSpacing.gapSm,
              Text(
                'Fasilitas pembiayaan lunak, talangan sertifikasi guru, dan renovasi dengan jasa rendah koperasi '
                'serta 0% biaya admin untuk keluarga besar SMKN 2 Semarang.',
                style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
              ),
              AppSpacing.gapMd,
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final t in ['Plafon s/d 20 Juta', 'Tenor hingga 24 Bulan', 'Jasa Terjangkau'])
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                      decoration: const BoxDecoration(
                        color: AppColors.whiteGlass,
                        borderRadius: AppRadius.brFull,
                      ),
                      child: Text(t, style: AppTypography.labelSm.copyWith(color: AppColors.white)),
                    ),
                ],
              ),
            ],
          ),
        ),
        AppSpacing.section,
        if (isGuru)
          LoanSimulator(settings: settings)
        else
          const ProvitaCard(
            key: ValueKey('loans-locked'),
            child: Column(
              children: [
                TintedIcon(
                  icon: Symbols.lock,
                  size: 64,
                  iconSize: 32,
                  background: AppColors.hairline,
                  foreground: AppColors.subtle,
                ),
                AppSpacing.gapMd,
                Text('Khusus Guru & Staf', style: AppTypography.titleMd),
                AppSpacing.gapXs,
                Text(
                  'Layanan pinjaman hanya untuk pendidik dan tenaga kependidikan SMKN 2 Semarang. '
                  'Siswa dapat terus menabung lewat Tabungan Siswa dan Tabungan Pendidikan.',
                  style: AppTypography.bodyMd,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        AppSpacing.section,
        const SectionHeader(
          title: 'Keunggulan Pinjaman Guru',
          trailing: StatusBadge(label: 'Koperasi Sekolah', tone: BadgeTone.neutral),
        ),
        AppSpacing.gapSm,
        const _Benefit(
          icon: Symbols.percent,
          title: 'Jasa Rendah Koperasi & Bank Mini',
          body: 'Jasa afirmatif dan transparan tanpa biaya provisi atau asuransi yang memberatkan.',
        ),
        const _Benefit(
          icon: Symbols.sync_alt,
          title: 'Autodebet Gaji / Tunjangan',
          body: 'Pembayaran angsuran terintegrasi praktis melalui rekening Bank Provita setiap awal bulan.',
        ),
        const _Benefit(
          icon: Symbols.verified_user,
          title: 'Proses Cepat & Tanpa Agunan Fisik',
          body: 'Verifikasi internal sekolah yang mudah, cukup rekomendasi Kepala Sekolah dan NIP/SK.',
        ),
        AppSpacing.section,
        if (isGuru) ...[
          const ProvitaCard(
            color: AppColors.warningSoft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Symbols.notifications_active, color: AppColors.warningInk),
                AppSpacing.gapSm,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Notifikasi Peluncuran Prioritas', style: AppTypography.labelMd),
                      Text(
                        'Aktifkan untuk menerima undangan pembukaan rekening pinjaman gelombang pertama sebelum kuota semester terpenuhi.',
                        style: AppTypography.bodySm,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppSpacing.gapMd,
          PrimaryButton(
            key: const ValueKey('loans-notify'),
            label: notify ? 'Pengingat Diaktifkan' : 'Beri Tahu Saya saat Rilis',
            icon: notify ? Symbols.done : Symbols.campaign,
            onPressed: notify
                ? null
                : () async {
                    await ref.read(loansNotifyProvider.notifier).enable();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pengingat Diaktifkan! Bapak/Ibu akan dihubungi saat rilis resmi.'),
                        ),
                      );
                    }
                  },
          ),
          AppSpacing.gapSm,
        ],
        SecondaryButton(
          label: 'Tanya Ruang Akuntansi',
          icon: Symbols.contact_support,
          onPressed: () => _showContact(context, settings.kontak),
        ),
      ],
    );
  }

  void _showContact(BuildContext context, KontakBankMini kontak) => showProvitaBottomSheet<void>(
    context: context,
    title: 'Layanan Bank Mini & Koperasi',
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Silakan berkunjung langsung ke ${kontak.lokasi} atau hubungi narahubung guru:',
          style: AppTypography.bodyMd,
        ),
        AppSpacing.gapMd,
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const InitialAvatar(initials: 'R', size: 40),
          title: Text(kontak.nama, style: AppTypography.labelMd),
          subtitle: Text(kontak.jam),
        ),
        AppSpacing.gapMd,
        PrimaryButton(
          label: 'WhatsApp',
          icon: Symbols.chat,
          onPressed: () async {
            final uri = Uri.parse(
              'https://wa.me/${kontak.whatsapp}?text=${Uri.encodeComponent('Halo, saya ingin bertanya tentang pinjaman Bank Provita.')}',
            );
            final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
            if (!ok && context.mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('WhatsApp tidak dapat dibuka.')));
            }
          },
        ),
        AppSpacing.gapSm,
        SecondaryButton(label: 'Tutup', onPressed: () => Navigator.pop(context)),
      ],
    ),
  );
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
    child: ProvitaCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TintedIcon(icon: icon, size: 40, iconSize: 20),
          AppSpacing.gapGutter,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.labelMd),
                Text(body, style: AppTypography.bodySm),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
