import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Logo Bank Provita (aset bundel).
class ProvitaLogo extends StatelessWidget {
  const new({this.size = 40, super.key});
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.28),
      child: Image.asset('assets/branding/icon.png', width: size, height: size),
    );
  }
}

/// Header merek di atas layar tab: logo + "Bank Provita [Digital]".
class BrandHeader extends StatelessWidget {
  const new({this.trailing, super.key});
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.sm, AppSpacing.sm),
      child: Row(
        children: [
          const ProvitaLogo(size: 36),
          AppSpacing.gapSm,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Bank Provita',
                      style: AppTypography.titleSm.copyWith(
                        color: AppColors.deepTeal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    AppSpacing.gapXs,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                      decoration: const BoxDecoration(
                        color: AppColors.emeraldTint,
                        borderRadius: AppRadius.brFull,
                      ),
                      child: Text(
                        'Digital',
                        style: AppTypography.labelSm.copyWith(color: AppColors.darkEmerald),
                      ),
                    ),
                  ],
                ),
                const Text('SMKN 2 Semarang', style: AppTypography.bodySm),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
