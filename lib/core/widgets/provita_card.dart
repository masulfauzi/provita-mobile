import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Kartu standar (design.md §4.3): latar `card`, radius 16, border 1 px
/// `outline`, bayangan halus. [accent] menambah garis 4 px di sisi atas.
class ProvitaCard extends StatelessWidget {
  const new({
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.cardPadding),
    this.onTap,
    this.color = AppColors.card,
    this.accent,
    this.borderRadius = AppRadius.brLg,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  final BorderRadius borderRadius;

  /// Warna garis aksen atas (mis. warna produk rekening).
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final content = Padding(padding: padding, child: child);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        boxShadow: AppShadows.card,
        border: AppShadows.cardBorder,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: accent == null
              ? content
              : ClipRRect(
                  borderRadius: borderRadius,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: accent!, width: 4)),
                    ),
                    child: content,
                  ),
                ),
        ),
      ),
    );
  }
}

/// Ikon bulat berlatar tint (dipakai grid layanan, notifikasi, transaksi).
class TintedIcon extends StatelessWidget {
  const new({
    required this.icon,
    this.background = AppColors.primarySoftStrong,
    this.foreground = AppColors.primary,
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

/// Avatar inisial nama: lingkaran `primary`, inisial putih, cincin 2 px.
class InitialAvatar extends StatelessWidget {
  const new({required this.initials, this.size = 40, super.key});
  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.primarySoftStrong, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypography.labelMd.copyWith(color: AppColors.onPrimary, fontSize: size * 0.33),
      ),
    );
  }
}
