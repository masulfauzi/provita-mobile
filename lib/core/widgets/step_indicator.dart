import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Indikator langkah (alur QRIS 4 langkah, ubah PIN 3 langkah).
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
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: done || active ? AppColors.primary : AppColors.hairline,
                shape: BoxShape.circle,
                border: active ? Border.all(color: AppColors.primarySoftStrong, width: 3) : null,
              ),
              alignment: Alignment.center,
              child: done
                  ? const Icon(Symbols.check, size: 16, color: AppColors.white)
                  : Text(
                      '${i + 1}',
                      style: AppTypography.labelMd.copyWith(
                        color: active ? AppColors.white : AppColors.subtle,
                      ),
                    ),
            ),
            const SizedBox(height: 4),
            Text(
              steps[i],
              style: AppTypography.labelSm.copyWith(
                color: done || active ? AppColors.primary : AppColors.subtle,
              ),
            ),
          ],
        ),
      );
      if (i < steps.length - 1) {
        children.add(
          Expanded(
            child: Container(
              height: 2,
              margin: const EdgeInsets.only(bottom: 18, left: 4, right: 4),
              color: i < current ? AppColors.primary : AppColors.outline,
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
