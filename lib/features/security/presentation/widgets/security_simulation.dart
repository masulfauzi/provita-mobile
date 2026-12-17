import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/device_name.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';
import 'package:bank_provita/features/security/presentation/providers/security_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// PIN, limit harian, dan daftar perangkat: simulasi tanpa dukungan backend,
/// hanya tampil bila flag masing-masing menyala.
class SecuritySimulation extends ConsumerWidget {
  const SecuritySimulation({super.key});

  void _toast(BuildContext context, String message) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _report(BuildContext context, Future<Result<void>> action, String success) async {
    final result = await action;
    if (!context.mounted) return;
    _toast(context, result.when(success: (_) => success, failure: (f) => f.message));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(featureFlagsProvider);
    return switch (ref.watch(securityOverviewControllerProvider)) {
      AsyncData(value: final o) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (flags.pin) ...[
            AppSpacing.section,
            const SectionHeader(title: 'PIN Transaksi (simulasi)'),
            AppSpacing.gapSm,
            ProvitaCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                key: const ValueKey('security-change-pin'),
                leading: const TintedIcon(icon: Symbols.pin, size: 40, iconSize: 20),
                title: const Text('Ubah PIN Transaksi 6-Digit', style: AppTypography.labelMd),
                trailing: const Icon(Symbols.chevron_right),
                onTap: () => context.push(AppRoutes.changePin),
              ),
            ),
          ],
          if (flags.limit) ..._limit(context, ref, o),
          if (flags.perangkat) ..._perangkat(context, ref, o),
        ],
      ),
      AsyncError(:final error) => ErrorState(
        error: error,
        compact: true,
        onRetry: () => ref.invalidate(securityOverviewControllerProvider),
      ),
      _ => const ShimmerList(),
    };
  }

  List<Widget> _limit(BuildContext context, WidgetRef ref, SecurityOverview o) {
    final ctrl = ref.read(securityOverviewControllerProvider.notifier);
    final jenis = ref.watch(sessionProvider)?.nasabah.jenis;
    final pemakaian = o.limitHarian == 0 ? 0.0 : (o.terpakaiHariIni / o.limitHarian).clamp(0.0, 1.0);
    return [
      AppSpacing.section,
      const SectionHeader(
        title: 'Limit Belanja & Transfer',
        trailing: StatusBadge(label: 'Simulasi', tone: BadgeTone.info),
      ),
      AppSpacing.gapSm,
      ProvitaCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const TintedIcon(icon: Symbols.account_balance_wallet, size: 40, iconSize: 20),
                AppSpacing.gapGutter,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        jenis == JenisNasabah.siswa
                            ? 'Limit Transaksi Harian Siswa'
                            : 'Limit Transaksi Harian',
                        style: AppTypography.labelMd,
                      ),
                      const Text('Proteksi saldo tabungan', style: AppTypography.bodySm),
                    ],
                  ),
                ),
                Text.rich(
                  TextSpan(
                    text: rupiah(o.limitHarian),
                    style: AppTypography.amount,
                    children: const [TextSpan(text: ' / hari', style: AppTypography.bodySm)],
                  ),
                ),
              ],
            ),
            AppSpacing.gapMd,
            ClipRRect(
              borderRadius: AppRadius.brFull,
              child: LinearProgressIndicator(
                value: pemakaian,
                minHeight: 8,
                backgroundColor: AppColors.hairline,
                color: pemakaian > 0.8 ? AppColors.dangerInk : AppColors.success,
              ),
            ),
            AppSpacing.gapSm,
            Row(
              children: [
                const Expanded(child: Text('Terpakai hari ini (Kantin & SPP)', style: AppTypography.bodySm)),
                Text(rupiah(o.terpakaiHariIni), style: AppTypography.labelMd),
              ],
            ),
            Row(
              children: [
                const Expanded(child: Text('Sisa kuota harian', style: AppTypography.bodySm)),
                Text(rupiah(o.sisaKuota), style: AppTypography.labelMd.copyWith(color: AppColors.successInk)),
              ],
            ),
            AppSpacing.gapMd,
            const Text('Pilih batas harian akun:', style: AppTypography.labelSm),
            AppSpacing.gapSm,
            Row(
              children: [
                for (final p in o.pilihanLimit)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: _LimitOption(
                        option: p,
                        selected: p.nominal == o.limitHarian,
                        onTap: () async {
                          if (p.butuhIzin) {
                            await showProvitaBottomSheet<void>(
                              context: context,
                              title: 'Butuh Izin Wali',
                              builder: (context) => Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Text(
                                    'Limit di atas Rp 500.000 memerlukan verifikasi digital wali kelas atau orang tua '
                                    'siswa. Ajukan di Ruang Bank Mini dengan membawa surat izin wali.',
                                    style: AppTypography.bodyMd,
                                  ),
                                  AppSpacing.gapLg,
                                  PrimaryButton(
                                    label: 'Saya Mengerti',
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                ],
                              ),
                            );
                            return;
                          }
                          await _report(context, ctrl.setLimit(p.nominal), 'Pengaturan diperbarui');
                        },
                      ),
                    ),
                  ),
              ],
            ),
            AppSpacing.gapSm,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Symbols.info, size: 14, color: AppColors.subtle),
                AppSpacing.gapXs,
                Expanded(
                  child: Text(
                    '*Limit di atas Rp 500.000 memerlukan verifikasi digital wali kelas atau orang tua siswa.',
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.muted,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _perangkat(BuildContext context, WidgetRef ref, SecurityOverview o) {
    final ctrl = ref.read(securityOverviewControllerProvider.notifier);
    final deviceName = ref.watch(currentDeviceNameProvider).value;
    return [
      AppSpacing.section,
      SectionHeader(
        title: 'Perangkat Terdaftar',
        trailing: StatusBadge(label: '${o.perangkat.length} Aktif'),
      ),
      AppSpacing.gapSm,
      ProvitaCard(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            for (final (i, d) in o.perangkat.indexed) ...[
              if (i > 0) const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
              ListTile(
                leading: TintedIcon(
                  icon: d.jenis == JenisPerangkat.phone ? Symbols.smartphone : Symbols.tablet_android,
                  size: 40,
                  iconSize: 20,
                  background: d.perangkatIni ? AppColors.primarySoftStrong : AppColors.hairline,
                  foreground: d.perangkatIni ? AppColors.primary : AppColors.muted,
                ),
                title: Row(
                  children: [
                    Flexible(
                      child: Text(
                        d.perangkatIni && deviceName != null && deviceName != 'Perangkat'
                            ? deviceName
                            : d.nama,
                        style: AppTypography.labelMd,
                      ),
                    ),
                    if (d.perangkatIni) ...[
                      AppSpacing.gapXs,
                      const StatusBadge(label: 'Perangkat Ini', tone: BadgeTone.brand),
                    ],
                  ],
                ),
                subtitle: Text(
                  d.perangkatIni
                      ? '${d.lokasi} • Aktif sekarang'
                      : '${d.lokasi} • Terakhir aktif ${waktuLalu(d.terakhirAktif)}',
                ),
                trailing: d.perangkatIni
                    ? null
                    : IconButton(
                        tooltip: 'Keluarkan Perangkat',
                        icon: const Icon(Symbols.logout, color: AppColors.dangerInk),
                        onPressed: () => _report(context, ctrl.revokeDevice(d.id), '${d.nama} dikeluarkan'),
                      ),
              ),
            ],
            if (o.perangkat.length > 1)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.dangerInk,
                    side: const BorderSide(color: AppColors.dangerSoft),
                    minimumSize: const Size.fromHeight(44),
                  ),
                  onPressed: () => _report(context, ctrl.revokeOthers(), 'Semua perangkat lain dikeluarkan'),
                  icon: const Icon(Symbols.no_sim),
                  label: const Text('Keluarkan Dari Semua Perangkat Lain'),
                ),
              ),
          ],
        ),
      ),
    ];
  }
}

class _LimitOption extends StatelessWidget {
  const _LimitOption({required this.option, required this.selected, required this.onTap});
  final PilihanLimit option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.primarySoftStrong : AppColors.canvas,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.brMd,
      side: BorderSide(color: selected ? AppColors.primary : AppColors.outline, width: selected ? 1.5 : 1),
    ),
    child: InkWell(
      borderRadius: AppRadius.brMd,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutter),
        child: Column(
          children: [
            Text(
              '${rupiahRingkas(option.nominal)}${option.butuhIzin ? '*' : ''}',
              style: AppTypography.labelMd.copyWith(color: selected ? AppColors.primary : AppColors.ink),
            ),
            Text(option.label, style: AppTypography.labelSm),
          ],
        ),
      ),
    ),
  );
}
