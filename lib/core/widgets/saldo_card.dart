import 'dart:ui' show ImageFilter;

import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

enum SaldoCardVariant {
  /// Gradien saldo `primaryHover → primaryContainer` (rekening utama).
  primary,

  /// Kartu rekening standar (design.md §5.4): putih, garis aksen 4 px
  /// dan ikon sesuai produk.
  soft,
}

/// Kartu saldo & identitas rekening (design.md §5.3).
class SaldoCard extends StatelessWidget {
  const new({
    required this.title,
    required this.nomor,
    required this.saldoSen,
    this.saldoLabel = 'Saldo',
    this.hidden = false,
    this.onToggleHidden,
    this.badge,
    this.chips = const [],
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.onDetail,
    this.variant = SaldoCardVariant.primary,
    this.jenis,
    super.key,
  });

  final String title;
  final String nomor;

  /// Saldo dalam sen.
  final int saldoSen;
  final String saldoLabel;
  final bool hidden;
  final VoidCallback? onToggleHidden;

  /// Badge identitas kecil di kanan atas (mis. "SPP & Ujian").
  final String? badge;

  /// Chip saldo sekunder / keterangan di bawah saldo.
  final List<String> chips;
  final String? primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final VoidCallback? onDetail;
  final SaldoCardVariant variant;

  /// Produk rekening — menentukan warna aksen & ikon pada varian [SaldoCardVariant.soft].
  final JenisRekening? jenis;

  bool get _primary => variant == SaldoCardVariant.primary;

  @override
  Widget build(BuildContext context) {
    final fg = _primary ? AppColors.white : AppColors.ink;
    final muted = _primary ? AppColors.whiteMuted : AppColors.muted;
    final product = ProductStyle.of(jenis);

    return Container(
      decoration: BoxDecoration(
        gradient: _primary ? AppColors.saldoGradient : null,
        color: _primary ? null : AppColors.card,
        borderRadius: AppRadius.brLg,
        boxShadow: _primary ? AppShadows.raised : AppShadows.card,
        border: _primary ? null : AppShadows.cardBorder,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (_primary)
            const SaldoGlow()
          else
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: ColoredBox(color: product.accent, child: const SizedBox(height: 4)),
            ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.saldoPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    if (_primary) ...[
                      const _Dot(),
                      AppSpacing.gapSm,
                    ] else ...[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: product.iconBackground,
                          borderRadius: AppRadius.brMd,
                        ),
                        child: Icon(product.icon, size: 20, color: product.iconColor),
                      ),
                      AppSpacing.gapGutter,
                    ],
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.titleMd.copyWith(color: fg),
                      ),
                    ),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                        decoration: BoxDecoration(
                          color: _primary ? AppColors.whiteGlass : AppColors.primarySoftStrong,
                          borderRadius: AppRadius.brFull,
                        ),
                        child: Text(
                          badge!.toUpperCase(),
                          style: AppTypography.labelSm.copyWith(
                            color: _primary ? AppColors.onPrimaryContainer : AppColors.primaryHover,
                          ),
                        ),
                      ),
                  ],
                ),
                AppSpacing.gapXs,
                Text(
                  hidden ? '•••• •••• ••' : samarkanNomor(nomor),
                  style: AppTypography.bodyMd.copyWith(
                    color: muted,
                    letterSpacing: 1.5,
                    fontFeatures: AppTypography.numericFeatures,
                  ),
                ),
                AppSpacing.gapMd,
                Text(
                  saldoLabel.toUpperCase(),
                  style: AppTypography.labelSm.copyWith(
                    color: _primary ? AppColors.onPrimaryContainer : AppColors.muted,
                  ),
                ),
                AppSpacing.gapXs,
                Row(
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          hidden ? rupiahTersembunyi : rupiahSen(saldoSen),
                          style: AppTypography.balance.copyWith(color: fg),
                        ),
                      ),
                    ),
                    if (onToggleHidden != null) ...[
                      AppSpacing.gapSm,
                      IconButton(
                        tooltip: hidden ? 'Tampilkan saldo' : 'Sembunyikan saldo',
                        onPressed: onToggleHidden,
                        style: IconButton.styleFrom(
                          backgroundColor: _primary ? AppColors.whiteGlass : AppColors.hairline,
                          fixedSize: const Size.square(40),
                          minimumSize: const Size.square(40),
                        ),
                        icon: Icon(
                          hidden ? Symbols.visibility_off : Symbols.visibility,
                          size: 20,
                          color: _primary ? AppColors.white : AppColors.muted,
                        ),
                      ),
                    ],
                  ],
                ),
                if (chips.isNotEmpty) ...[
                  AppSpacing.gapSm,
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final chip in chips)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _primary ? AppColors.whiteGlass : AppColors.successSoft,
                            borderRadius: AppRadius.brFull,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Symbols.check_circle,
                                size: 14,
                                color: _primary ? AppColors.white : AppColors.successInk,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                chip,
                                style: AppTypography.labelSm.copyWith(
                                  color: _primary ? AppColors.white : AppColors.successInk,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
                if (primaryActionLabel != null || onDetail != null) ...[
                  AppSpacing.gapMd,
                  Row(
                    children: [
                      if (primaryActionLabel != null)
                        _PillButton(
                          label: primaryActionLabel!,
                          icon: Symbols.add_circle,
                          onTap: onPrimaryAction,
                          background: _primary ? AppColors.white : AppColors.primary,
                          foreground: _primary ? AppColors.primary : AppColors.white,
                        ),
                      const Spacer(),
                      if (onDetail != null)
                        _PillButton(
                          label: 'Rincian',
                          trailingIcon: Symbols.arrow_forward,
                          onTap: onDetail,
                          background: _primary ? AppColors.whiteGlass : AppColors.hairline,
                          foreground: _primary ? AppColors.white : AppColors.primary,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Cahaya biru langit di pojok kanan atas kartu/panel bergradien.
class SaldoGlow extends StatelessWidget {
  const new({this.size = 288, this.right = -80, this.top = -96, super.key});

  final double size;
  final double right;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: right,
      top: top,
      child: ExcludeSemantics(
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.aksen.withValues(alpha: .25)),
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const SizedBox.square(
    dimension: 6,
    child: DecoratedBox(
      decoration: BoxDecoration(color: AppColors.aksen, shape: BoxShape.circle),
    ),
  );
}

class _PillButton extends StatelessWidget {
  const new({
    required this.label,
    required this.background,
    required this.foreground,
    this.onTap,
    this.icon,
    this.trailingIcon,
  });

  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;
  final IconData? icon;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: AppRadius.brFull,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brFull,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 18, color: foreground), const SizedBox(width: 6)],
              Text(label, style: AppTypography.labelMd.copyWith(color: foreground)),
              if (trailingIcon != null) ...[
                const SizedBox(width: 6),
                Icon(trailingIcon, size: 16, color: foreground),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
