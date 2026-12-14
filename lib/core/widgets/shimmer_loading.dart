import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// Skeleton memuat: `hairline` dengan kilau ke `canvas` (design.md §5.13).
class ShimmerLoading extends StatelessWidget {
  const new({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(baseColor: AppColors.hairline, highlightColor: AppColors.canvas, child: child);
  }
}

class ShimmerBox extends StatelessWidget {
  const new({this.width, this.height = 16, this.radius = AppRadius.brBase, super.key});
  final double? width;
  final double height;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: AppColors.hairline, borderRadius: radius),
    );
  }
}

/// Placeholder daftar transaksi.
class ShimmerList extends StatelessWidget {
  const new({this.count = 4, super.key});
  final int count;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Column(
        children: [
          for (var i = 0; i < count; i++)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
              child: Row(
                children: [
                  ShimmerBox(width: 40, height: 40, radius: AppRadius.brFull),
                  AppSpacing.gapGutter,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShimmerBox(width: 160),
                        AppSpacing.gapSm,
                        ShimmerBox(width: 100, height: 12),
                      ],
                    ),
                  ),
                  ShimmerBox(width: 72),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Placeholder kartu saldo.
class ShimmerCard extends StatelessWidget {
  const new({this.height = 200, super.key});
  final double height;

  @override
  Widget build(BuildContext context) {
    return ShimmerLoading(
      child: Padding(
        padding: AppSpacing.screen,
        child: ShimmerBox(height: height, radius: AppRadius.brLg),
      ),
    );
  }
}
