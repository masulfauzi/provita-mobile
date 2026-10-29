import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

enum BadgeTone { success, warning, danger, info, neutral, brand }

/// Badge pil untuk status & tag kecil.
class StatusBadge extends StatelessWidget {
  const new({required this.label, this.tone = BadgeTone.success, this.icon, super.key});

  final String label;
  final BadgeTone tone;
  final IconData? icon;

  (Color, Color) get _colors => switch (tone) {
    BadgeTone.success => (AppColors.emeraldTint, AppColors.darkEmerald),
    BadgeTone.warning => (AppColors.amberTint, AppColors.tertiary),
    BadgeTone.danger => (AppColors.dangerTint, AppColors.error),
    BadgeTone.info => (AppColors.indigoTint, AppColors.indigo),
    BadgeTone.neutral => (AppColors.slate100, AppColors.slate600),
    BadgeTone.brand => (AppColors.lightTeal, AppColors.deepTeal),
  };

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: AppRadius.brFull),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 12, color: fg), const SizedBox(width: 2)],
          Text(label, style: AppTypography.labelSm.copyWith(color: fg)),
        ],
      ),
    );
  }
}
