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
    BadgeTone.success => (AppColors.successSoft, AppColors.successInk),
    BadgeTone.warning => (AppColors.warningSoft, AppColors.warningInk),
    BadgeTone.danger => (AppColors.dangerSoft, AppColors.dangerInk),
    BadgeTone.info => (AppColors.infoSoft, AppColors.infoInk),
    BadgeTone.neutral => (AppColors.hairline, AppColors.muted),
    BadgeTone.brand => (AppColors.primarySoftStrong, AppColors.primary),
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
