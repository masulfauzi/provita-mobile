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

class SecurityPage extends ConsumerWidget {
  const SecurityPage({super.key});

  void _toast(BuildContext context, String message) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _report(BuildContext context, Future<Result<void>> action, String success) async {
    final result = await action;
    if (!context.mounted) return;
    _toast(context, result.when(success: (_) => success, failure: (f) => f.message));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(securityOverviewControllerProvider);
    final biometric = ref.watch(biometricSettingProvider);
    final peran = ref.watch(sessionProvider)?.nasabah.peran ?? Peran.siswa;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Keamanan Akun'),
            Text('Proteksi Akun Bank Mini SMKN 2', style: AppTypography.bodySm),
          ],
        ),
      ),
      body: switch (overview) {
        AsyncData(:final value) => _body(context, ref, value, biometric: biometric, peran: peran),
        AsyncError(:final error) => ErrorState(
          error: error,
          onRetry: () => ref.invalidate(securityOverviewControllerProvider),
        ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  Widget _body(
    BuildContext context,
    WidgetRef ref,
    SecurityOverview o, {
    required bool biometric,
    required Peran peran,
  }) {
    final ctrl = ref.read(securityOverviewControllerProvider.notifier);
    final deviceName = ref.watch(currentDeviceNameProvider).value;
    final score = securityScore(o, biometricEnabled: biometric);
    final level = score >= 80 ? 'Sangat Baik' : (score >= 60 ? 'Baik' : 'Perlu Ditingkatkan');
    final pemakaian = o.limitHarian == 0 ? 0.0 : (o.terpakaiHariIni / o.limitHarian).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.xl),
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: const BoxDecoration(gradient: AppColors.saldoGradient, borderRadius: AppRadius.brLg),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 72,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: score / 100,
                      strokeWidth: 7,
                      backgroundColor: AppColors.whiteGlass,
                      color: AppColors.secondaryFixedDim,
                    ),
                    Center(
                      child: Text(
                        '$score%',
                        key: const ValueKey('security-score'),
                        style: AppTypography.titleSm.copyWith(color: AppColors.white),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.gapMd,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Status Perlindungan',
                      style: AppTypography.labelSm.copyWith(color: AppColors.lightTeal),
                    ),
                    Text(
                      'Tingkat Keamanan: $level',
                      style: AppTypography.titleSm.copyWith(color: AppColors.white),
                    ),
                    Text(
                      biometric
                          ? 'PIN & Biometrik aktif. Akun terlindungi dari akses tidak sah di area sekolah.'
                          : 'Aktifkan biometrik untuk meningkatkan perlindungan akun.',
                      style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        AppSpacing.section,
        const SectionHeader(title: 'Kredensial Transaksi'),
        AppSpacing.gapSm,
        ProvitaCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              ListTile(
                key: const ValueKey('security-change-pin'),
                leading: const TintedIcon(icon: Symbols.pin, size: 40, iconSize: 20),
                title: const Text('Ubah PIN Transaksi 6-Digit', style: AppTypography.labelMd),
                subtitle: Text(
                  o.pinTerakhirDiubahHari == 0
                      ? 'Baru saja diubah'
                      : 'Terakhir diubah ${o.pinTerakhirDiubahHari ~/ 30} bulan lalu',
                ),
                trailing: const Icon(Symbols.chevron_right),
                onTap: () => context.push(AppRoutes.changePin),
              ),
              const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
              SwitchListTile(
                key: const ValueKey('security-biometric'),
                secondary: const TintedIcon(icon: Symbols.fingerprint, size: 40, iconSize: 20),
                title: const Text('Biometrik (Sidik Jari / Face ID)', style: AppTypography.labelMd),
                subtitle: Text(
                  'Login cepat & konfirmasi transaksi kantin di bawah ${rupiah(o.biometrikMaksTanpaPin)} '
                  'tanpa perlu memasukkan PIN berulang kali.',
                ),
                value: biometric,
                onChanged: (v) async {
                  final error = await ref.read(biometricSettingProvider.notifier).set(enabled: v);
                  if (context.mounted) _toast(context, error ?? 'Pengaturan diperbarui');
                },
              ),
            ],
          ),
        ),
        AppSpacing.section,
        const SectionHeader(
          title: 'Limit Belanja & Transfer',
          trailing: StatusBadge(label: 'Kebijakan SMKN 2', tone: BadgeTone.info),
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
                          peran == Peran.siswa ? 'Limit Transaksi Harian Siswa' : 'Limit Transaksi Harian',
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
                  backgroundColor: AppColors.slate100,
                  color: pemakaian > 0.8 ? AppColors.danger : AppColors.emerald,
                ),
              ),
              AppSpacing.gapSm,
              Row(
                children: [
                  const Expanded(
                    child: Text('Terpakai hari ini (Kantin & SPP)', style: AppTypography.bodySm),
                  ),
                  Text(rupiah(o.terpakaiHariIni), style: AppTypography.labelMd),
                ],
              ),
              Row(
                children: [
                  const Expanded(child: Text('Sisa kuota harian', style: AppTypography.bodySm)),
                  Text(
                    rupiah(o.sisaKuota),
                    style: AppTypography.labelMd.copyWith(color: AppColors.darkEmerald),
                  ),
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
                  const Icon(Symbols.info, size: 14, color: AppColors.slate400),
                  AppSpacing.gapXs,
                  Expanded(
                    child: Text(
                      '*Limit di atas Rp 500.000 memerlukan verifikasi digital wali kelas atau orang tua siswa.',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.slate400,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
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
                    background: d.perangkatIni ? AppColors.lightTeal : AppColors.slate100,
                    foreground: d.perangkatIni ? AppColors.deepTeal : AppColors.slate600,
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
                          icon: const Icon(Symbols.logout, color: AppColors.danger),
                          onPressed: () => _report(context, ctrl.revokeDevice(d.id), '${d.nama} dikeluarkan'),
                        ),
                ),
              ],
              if (o.perangkat.length > 1)
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.dangerTint),
                      minimumSize: const Size.fromHeight(44),
                    ),
                    onPressed: () =>
                        _report(context, ctrl.revokeOthers(), 'Semua perangkat lain dikeluarkan'),
                    icon: const Icon(Symbols.no_sim),
                    label: const Text('Keluarkan Dari Semua Perangkat Lain'),
                  ),
                ),
            ],
          ),
        ),
        AppSpacing.section,
        const ProvitaCard(
          color: AppColors.surfaceContainerLow,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Symbols.timer, color: AppColors.deepTeal),
              AppSpacing.gapGutter,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Kebijakan Auto-Logout Sekolah (5 Menit)', style: AppTypography.labelMd),
                    AppSpacing.gapXs,
                    Text(
                      'Sesi Bank Mini Provita akan keluar otomatis jika tidak ada aktivitas selama 5 menit untuk '
                      'melindungi privasi Anda saat ponsel dipinjamkan atau diletakkan di kelas.',
                      style: AppTypography.bodySm,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LimitOption extends StatelessWidget {
  const _LimitOption({required this.option, required this.selected, required this.onTap});
  final PilihanLimit option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: selected ? AppColors.lightTeal : AppColors.slate50,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.brMd,
      side: BorderSide(color: selected ? AppColors.deepTeal : AppColors.slate200, width: selected ? 1.5 : 1),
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
              style: AppTypography.labelMd.copyWith(
                color: selected ? AppColors.deepTeal : AppColors.slate900,
              ),
            ),
            Text(option.label, style: AppTypography.labelSm),
          ],
        ),
      ),
    ),
  );
}
