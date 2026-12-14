import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Logo Bank Provita (design.md §7): persegi membulat (radius 11/40)
/// `primary`, huruf **P** putih, titik `aksen` di kanan bawah.
/// [onDark] → persegi putih, huruf `primary` (untuk latar bergradien).
class ProvitaLogo extends StatelessWidget {
  const new({this.size = 40, this.onDark = false, super.key});
  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final dot = size * 0.2;
    return Semantics(
      label: 'Logo Bank Provita',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: onDark ? AppColors.white : AppColors.primary,
                  borderRadius: BorderRadius.circular(size * 11 / 40),
                ),
              ),
            ),
            Center(
              child: Text(
                'P',
                textScaler: TextScaler.noScaling,
                style: TextStyle(
                  fontFamily: AppTypography.fontFamily,
                  fontSize: size * 0.55,
                  height: 1,
                  fontWeight: FontWeight.w700,
                  color: onDark ? AppColors.primary : AppColors.white,
                ),
              ),
            ),
            Positioned(
              right: size * 0.16,
              bottom: size * 0.16,
              child: Container(
                width: dot,
                height: dot,
                decoration: const BoxDecoration(color: AppColors.aksen, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Header merek di atas layar tab: logo + "Bank Provita" /
/// "BANK MINI SMKN 2 SEMARANG".
class BrandHeader extends StatelessWidget {
  const new({this.trailing, super.key});
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.sm, AppSpacing.sm),
      child: Row(
        children: [
          const ProvitaLogo(),
          AppSpacing.gapGutter,
          const Expanded(child: BrandWordmark()),
          ?trailing,
        ],
      ),
    );
  }
}

/// Teks merek dua baris di samping logo.
class BrandWordmark extends StatelessWidget {
  const new({this.onDark = false, super.key});
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Bank Provita',
          style: AppTypography.titleMd.copyWith(color: onDark ? AppColors.white : AppColors.ink),
        ),
        Text(
          'BANK MINI SMKN 2 SEMARANG',
          style: AppTypography.labelSm.copyWith(
            color: onDark ? AppColors.onPrimaryContainer : AppColors.primary,
          ),
        ),
      ],
    );
  }
}
