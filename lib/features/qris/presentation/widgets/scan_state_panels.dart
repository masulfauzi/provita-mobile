import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Panel "QR Tidak Dikenali".
class InvalidQrPanel extends StatelessWidget {
  const InvalidQrPanel({required this.reason, required this.onRetry, required this.onHelp, super.key});
  final String reason;
  final VoidCallback onRetry;
  final VoidCallback onHelp;

  @override
  Widget build(BuildContext context) => _Panel(
    icon: Symbols.warning,
    iconBg: AppColors.dangerSoft,
    iconFg: AppColors.dangerInk,
    title: 'QR Tidak Dikenali',
    message:
        'Kode QR tidak valid, rusak, atau belum terdaftar di sistem merchant Bank Provita SMKN 2 Semarang.',
    detail: Container(
      padding: const EdgeInsets.all(AppSpacing.gutter),
      decoration: const BoxDecoration(color: AppColors.hairline, borderRadius: AppRadius.brMd),
      child: Row(
        children: [
          const Icon(Symbols.qr_code_scanner, color: AppColors.muted),
          AppSpacing.gapSm,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Format kode tidak didukung', style: AppTypography.labelMd),
                Text('Pastikan QR memiliki logo QRIS resmi • $reason', style: AppTypography.bodySm),
              ],
            ),
          ),
        ],
      ),
    ),
    primaryLabel: 'Coba Pindai Ulang',
    primaryIcon: Symbols.replay,
    onPrimary: onRetry,
    secondaryLabel: 'Hubungi Bantuan Kasir',
    onSecondary: onHelp,
  );
}

/// Panel "Akses Kamera Diperlukan".
class CameraPermissionPanel extends StatelessWidget {
  const CameraPermissionPanel({required this.onAllow, required this.onSettings, super.key});
  final VoidCallback onAllow;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) => _Panel(
    icon: Symbols.no_photography,
    iconBg: AppColors.warningSoft,
    iconFg: AppColors.warningInk,
    title: 'Akses Kamera Diperlukan',
    message: 'Bank Provita memerlukan akses kamera perangkat untuk membaca kode pembayaran QRIS dengan aman dan cepat.',
    detail: const Row(
      children: [
        Icon(Symbols.verified_user, size: 18, color: AppColors.success),
        AppSpacing.gapSm,
        Expanded(
          child: Text(
            'Privasi terlindungi: Kamera hanya aktif saat jendela pemindai QRIS terbuka.',
            style: AppTypography.bodySm,
          ),
        ),
      ],
    ),
    primaryLabel: 'Izinkan Kamera Sekarang',
    primaryIcon: Symbols.videocam,
    onPrimary: onAllow,
    secondaryLabel: 'Buka Pengaturan HP',
    onSecondary: onSettings,
  );
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.title,
    required this.message,
    required this.detail,
    required this.primaryLabel,
    required this.primaryIcon,
    required this.onPrimary,
    required this.secondaryLabel,
    required this.onSecondary,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String title;
  final String message;
  final Widget detail;
  final String primaryLabel;
  final IconData primaryIcon;
  final VoidCallback onPrimary;
  final String secondaryLabel;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: ProvitaCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TintedIcon(icon: icon, background: iconBg, foreground: iconFg, size: 72, iconSize: 36),
            AppSpacing.gapMd,
            Text(title, style: AppTypography.headlineSm, textAlign: TextAlign.center),
            AppSpacing.gapSm,
            Text(message, style: AppTypography.bodyMd, textAlign: TextAlign.center),
            AppSpacing.gapMd,
            detail,
            AppSpacing.gapLg,
            PrimaryButton(label: primaryLabel, icon: primaryIcon, onPressed: onPrimary),
            AppSpacing.gapSm,
            SecondaryButton(label: secondaryLabel, onPressed: onSecondary),
          ],
        ),
      ),
    ),
  );
}
