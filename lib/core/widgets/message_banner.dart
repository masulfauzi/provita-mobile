import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

enum BannerTone { error, info, success, warning }

/// Pesan banner (design.md §5.10): radius 12, judul `bodyMd` 500,
/// detail `bodySm`.
class MessageBanner extends StatelessWidget {
  const new({required this.message, this.tone = BannerTone.info, this.detail, this.icon, super.key});

  final String message;
  final String? detail;
  final BannerTone tone;
  final IconData? icon;

  (Color bg, Color border, Color fg, IconData icon) get _style => switch (tone) {
    BannerTone.error => (
      AppColors.dangerSoft,
      AppColors.danger.withValues(alpha: .3),
      AppColors.dangerInk,
      Symbols.error,
    ),
    BannerTone.info => (AppColors.infoSoft, AppColors.primarySoftStrong, AppColors.infoInk, Symbols.info),
    BannerTone.success => (
      AppColors.successSoft,
      AppColors.success.withValues(alpha: .3),
      AppColors.successInk,
      Symbols.check_circle,
    ),
    BannerTone.warning => (
      AppColors.warningSoft,
      AppColors.warningInk.withValues(alpha: .3),
      AppColors.warningInk,
      Symbols.warning,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg, defaultIcon) = _style;
    return Semantics(
      liveRegion: tone == BannerTone.error,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.gutter),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: AppRadius.brMd,
          border: Border.all(color: border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(icon ?? defaultIcon, size: 20, color: fg)),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message,
                    style: AppTypography.bodyMd.copyWith(color: fg, fontWeight: FontWeight.w500),
                  ),
                  if (detail != null) ...[
                    const SizedBox(height: 2),
                    Text(detail!, style: AppTypography.bodySm.copyWith(color: fg)),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kotak tips keamanan (login): latar `primarySoft`, garis kiri 3 px
/// `primary`, ikon perisai, teks `bodySm` `muted`.
class SecurityTip extends StatelessWidget {
  const new({required this.message, this.title, super.key});

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.brMd,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.gutter),
        decoration: const BoxDecoration(
          color: AppColors.primarySoft,
          border: Border(left: BorderSide(color: AppColors.primary, width: 3)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExcludeSemantics(child: Icon(Symbols.shield, size: 20, color: AppColors.primary)),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null) Text(title!, style: AppTypography.labelMd),
                  Text(message, style: AppTypography.bodySm),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Badge "KONEKSI TERENKRIPSI": pill `primarySoft`, ikon gembok.
class EncryptedBadge extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: const BoxDecoration(color: AppColors.primarySoft, borderRadius: AppRadius.brFull),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const ExcludeSemantics(child: Icon(Symbols.lock, size: 12, color: AppColors.primaryHover)),
          const SizedBox(width: 4),
          Text('KONEKSI TERENKRIPSI', style: AppTypography.labelSm.copyWith(color: AppColors.primaryHover)),
        ],
      ),
    );
  }
}
