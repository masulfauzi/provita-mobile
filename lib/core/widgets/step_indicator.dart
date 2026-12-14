import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Indikator langkah (design.md §5.11): lingkaran 32 px — aktif `primary`,
/// selesai `success` + centang, belum bergaris `outlineStrong`.
class StepIndicator extends StatelessWidget {
  const new({required this.steps, required this.current, super.key});

  final List<String> steps;

  /// Indeks langkah aktif (0-based).
  final int current;

  @override
  Widget build(BuildContext context) {
    final children = <Widget>[];
    for (var i = 0; i < steps.length; i++) {
      final done = i < current;
      final active = i == current;
      children.add(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: done
                    ? AppColors.success
                    : active
                    ? AppColors.primary
                    : AppColors.card,
                shape: BoxShape.circle,
                border: done || active ? null : Border.all(color: AppColors.outlineStrong),
              ),
              alignment: Alignment.center,
              child: done
                  ? const Icon(Symbols.check, size: 16, color: AppColors.white)
                  : Text(
                      '${i + 1}',
                      style: AppTypography.labelMd.copyWith(
                        color: active ? AppColors.white : AppColors.muted,
                      ),
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              steps[i],
              style: AppTypography.labelSm.copyWith(
                color: active ? AppColors.primary : (done ? AppColors.ink : AppColors.muted),
              ),
            ),
          ],
        ),
      );
      if (i < steps.length - 1) {
        children.add(
          Expanded(
            child: Container(
              height: 1,
              margin: const EdgeInsets.only(top: 16, left: 4, right: 4),
              color: AppColors.outline,
            ),
          ),
        );
      }
    }
    return Semantics(
      label: 'Langkah ${current + 1} dari ${steps.length}: ${steps[current]}',
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}
