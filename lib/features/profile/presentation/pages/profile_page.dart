import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nasabah = ref.watch(sessionProvider)?.nasabah;
    if (nasabah == null) return const SizedBox.shrink();
    final rekening = ref.watch(rekeningListProvider);
    final hidden = ref.watch(saldoHiddenProvider);
    final flags = ref.watch(featureFlagsProvider);
    final env = ref.watch(envProvider);
    final version = ref.watch(appVersionProvider).value ?? '-';

    return SecureScreen(
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            children: [
              const BrandHeader(),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: const BoxDecoration(
                    gradient: AppColors.saldoGradient,
                    borderRadius: AppRadius.brLg,
                  ),
                  child: Row(
                    children: [
                      InitialAvatar(initials: inisial(nasabah.nama), size: 56),
                      AppSpacing.gapMd,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(nasabah.nama, style: AppTypography.titleMd.copyWith(color: AppColors.white)),
                            Text(
                              '${nasabah.peran.label} • ${nasabah.kelas ?? '-'}',
                              style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
                            ),
                            AppSpacing.gapXs,
                            Text(
                              '${nasabah.peran == Peran.siswa ? 'NIS' : 'NIP'} ${nasabah.nomorInduk} • ${nasabah.nomorNasabah}',
                              style: AppTypography.labelSm.copyWith(color: AppColors.primarySoftStrong),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: AppSpacing.screen,
                child: SectionHeader(
                  title: 'Rekening Saya',
                  trailing: IconButton(
                    tooltip: hidden ? 'Lihat Saldo' : 'Sembunyikan Saldo',
                    onPressed: ref.read(saldoHiddenProvider.notifier).toggle,
                    icon: Icon(hidden ? Symbols.visibility_off : Symbols.visibility, size: 20),
                  ),
                ),
              ),
              Padding(
                padding: AppSpacing.screen,
                child: ProvitaCard(
                  padding: EdgeInsets.zero,
                  child: switch (rekening) {
                    AsyncData(:final value) => Column(
                      children: [
                        for (final (i, r) in value.indexed) ...[
                          if (i > 0) const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                          ListTile(
                            leading: TintedIcon(
                              icon: r.bisaBayar ? Symbols.account_balance_wallet : Symbols.lock,
                              size: 40,
                              iconSize: 20,
                            ),
                            title: Text(r.nama, style: AppTypography.labelMd),
                            subtitle: Text('${r.jenis.label} • ${samarkanNomor(r.nomor)}'),
                            trailing: Text(
                              hidden ? 'Rp ••••' : rupiah(r.saldo),
                              style: AppTypography.amount.copyWith(fontSize: 14),
                            ),
                            onTap: () => context.go('${AppRoutes.transactions}?rekening=${r.id}'),
                          ),
                        ],
                      ],
                    ),
                    AsyncError(:final error) => ErrorState(
                      error: error,
                      compact: true,
                      onRetry: () => ref.invalidate(rekeningListProvider),
                    ),
                    _ => const ShimmerList(count: 2),
                  },
                ),
              ),
              AppSpacing.section,
              Padding(
                padding: AppSpacing.screen,
                child: ProvitaCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _MenuTile(
                        icon: Symbols.shield_lock,
                        title: 'Keamanan Akun',
                        subtitle: 'PIN, biometrik, limit, perangkat',
                        onTap: () => context.push(AppRoutes.security),
                      ),
                      _MenuTile(
                        icon: Symbols.qr_code_2,
                        title: 'QR Saya',
                        subtitle: 'Terima transfer dari sesama nasabah',
                        onTap: () => context.push(AppRoutes.qrReceive),
                      ),
                      if (flags.loans != FeatureState.disabled)
                        _MenuTile(
                          icon: Symbols.handshake,
                          title: 'Pinjaman Guru & Staf',
                          subtitle: flags.loans == FeatureState.comingSoon
                              ? 'Segera hadir'
                              : 'Ajukan pinjaman',
                          onTap: () => context.push(AppRoutes.loans),
                        ),
                      _MenuTile(
                        icon: Symbols.support_agent,
                        title: 'Bantuan',
                        subtitle: 'Kasir Bank Mini, Gedung Akuntansi Lt. 1',
                        onTap: () => _showHelp(context),
                      ),
                      if (env.enableDevPanel)
                        _MenuTile(
                          icon: Symbols.widgets,
                          title: 'Galeri Komponen',
                          subtitle: 'Khusus developer',
                          onTap: () => context.push(AppRoutes.devGallery),
                        ),
                    ],
                  ),
                ),
              ),
              AppSpacing.section,
              Padding(
                padding: AppSpacing.screen,
                child: OutlinedButton.icon(
                  key: const ValueKey('profile-logout'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.dangerInk,
                    side: const BorderSide(color: AppColors.dangerSoft),
                  ),
                  onPressed: () => _confirmLogout(context, ref),
                  icon: const Icon(Symbols.logout),
                  label: const Text('Keluar'),
                ),
              ),
              AppSpacing.gapMd,
              Center(
                child: Text(
                  '${env.appName} v$version${env.useMock ? ' • data contoh' : ''}',
                  style: AppTypography.labelSm.copyWith(color: AppColors.subtle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari Bank Provita?'),
        content: const Text('Anda perlu memasukkan PIN untuk masuk kembali.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Keluar')),
        ],
      ),
    );
    if (ok ?? false) await ref.read(sessionProvider.notifier).end();
  }

  void _showHelp(BuildContext context) => showProvitaBottomSheet<void>(
    context: context,
    title: 'Bantuan Bank Mini',
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kunjungi Ruang Kas Bank Mini Provita (Gedung Akuntansi Lt. 1) untuk setoran, reset PIN, '
          'atau kendala akun.',
          style: AppTypography.bodyMd,
        ),
        AppSpacing.gapMd,
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Symbols.schedule),
          title: Text('Senin – Jumat'),
          subtitle: Text('07.30 – 15.00 WIB'),
        ),
        const ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Symbols.person),
          title: Text('Pembina Bank Mini'),
          subtitle: Text('Guru Produktif Akuntansi & Keuangan'),
        ),
        AppSpacing.gapMd,
        PrimaryButton(label: 'Tutup', onPressed: () => Navigator.pop(context)),
      ],
    ),
  );
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: TintedIcon(icon: icon, size: 40, iconSize: 20),
    title: Text(title, style: AppTypography.labelMd),
    subtitle: Text(subtitle),
    trailing: const Icon(Symbols.chevron_right, color: AppColors.subtle),
    onTap: onTap,
  );
}
