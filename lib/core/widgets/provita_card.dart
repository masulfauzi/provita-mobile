import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Kartu putih level 1: radius 16, bayangan bertint, garis tipis.
class ProvitaCard extends StatelessWidget {
  const new({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.onTap,
    this.color = AppColors.white,
    this.borderRadius = AppRadius.brLg,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        boxShadow: AppShadows.level1,
        border: AppShadows.hairlineBorder,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Ikon bulat berlatar tint (dipakai grid layanan, notifikasi, transaksi).
class TintedIcon extends StatelessWidget {
  const new({
    required this.icon,
    this.background = AppColors.lightTeal,
    this.foreground = AppColors.deepTeal,
    this.size = 48,
    this.iconSize = 24,
    this.shape = BoxShape.circle,
    super.key,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;
  final double iconSize;
  final BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        shape: shape,
        borderRadius: shape == BoxShape.rectangle ? AppRadius.brMd : null,
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: iconSize, color: foreground),
    );
  }
}

/// Avatar inisial nama.
class InitialAvatar extends StatelessWidget {
  const new({required this.initials, this.size = 44, super.key});
  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(color: AppColors.secondaryContainer, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypography.titleSm.copyWith(
          color: AppColors.onSecondaryContainer,
          fontSize: size * 0.36,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
