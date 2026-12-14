import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Nada badge (design.md §5.5). `brand` = nada "utama".
enum BadgeTone { success, warning, danger, info, neutral, brand }

/// Badge pil: tinggi 24, padding 10, teks 11/700, titik 6 px opsional.
class StatusBadge extends StatelessWidget {
  const new({required this.label, this.tone = BadgeTone.success, this.icon, this.dot = false, super.key});

  final String label;
  final BadgeTone tone;
  final IconData? icon;

  /// Titik 6 px berwarna sama dengan teks di kiri label.
  final bool dot;

  static (Color, Color) colorsOf(BadgeTone tone) => switch (tone) {
    BadgeTone.success => (AppColors.success.withValues(alpha: .12), AppColors.successInk),
    BadgeTone.warning => (AppColors.warningSoft, AppColors.warningInk),
    BadgeTone.danger => (AppColors.danger.withValues(alpha: .12), AppColors.dangerInk),
    BadgeTone.info => (AppColors.infoInk.withValues(alpha: .10), AppColors.infoInk),
    BadgeTone.neutral => (AppColors.hairline, AppColors.muted),
    BadgeTone.brand => (AppColors.primarySoftStrong, AppColors.primaryHover),
  };

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = colorsOf(tone);
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: bg, borderRadius: AppRadius.brFull),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            SizedBox.square(
              dimension: 6,
              child: DecoratedBox(
                decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (icon != null) ...[Icon(icon, size: 12, color: fg), const SizedBox(width: 4)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.labelSm.copyWith(color: fg, letterSpacing: 0.22),
            ),
          ),
        ],
      ),
    );
  }
}
