import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Judul seksi dengan aksi opsional ("Lihat Semua").
class SectionHeader extends StatelessWidget {
  const new({
    required this.title,
    this.actionLabel = 'Lihat Semua',
    this.onAction,
    this.trailing,
    this.uppercase = false,
    super.key,
  });

  final String title;
  final String actionLabel;
  final VoidCallback? onAction;
  final Widget? trailing;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            uppercase ? title.toUpperCase() : title,
            style: uppercase
                ? AppTypography.labelMd.copyWith(color: AppColors.slate600, letterSpacing: 0.8)
                : AppTypography.titleSm,
          ),
        ),
        ?trailing,
        if (onAction != null)
          InkWell(
            onTap: onAction,
            borderRadius: AppRadius.brBase,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: 2),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(actionLabel, style: AppTypography.labelMd.copyWith(color: AppColors.deepTeal)),
                  const Icon(Symbols.chevron_right, size: 18, color: AppColors.deepTeal),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
