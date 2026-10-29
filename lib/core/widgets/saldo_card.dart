import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

enum SaldoCardVariant {
  /// Gradien Deep Teal → Dark Teal (rekening utama).
  primary,

  /// Latar lembut untuk rekening sekunder (berjangka / deposito).
  soft,
}

/// Kartu saldo & identitas rekening (DESIGN.md › Saldo & Account Hero Card).
class SaldoCard extends StatelessWidget {
  const new({
    required this.title,
    required this.nomor,
    required this.saldo,
    this.saldoLabel = 'Saldo Tersedia',
    this.hidden = false,
    this.onToggleHidden,
    this.badge,
    this.chips = const [],
    this.primaryActionLabel,
    this.onPrimaryAction,
    this.onDetail,
    this.variant = SaldoCardVariant.primary,
    super.key,
  });

  final String title;
  final String nomor;
  final int saldo;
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

  bool get _primary => variant == SaldoCardVariant.primary;

  @override
  Widget build(BuildContext context) {
    final fg = _primary ? AppColors.white : AppColors.slate900;
    final muted = _primary ? AppColors.whiteMuted : AppColors.slate600;

    return Container(
      decoration: BoxDecoration(
        gradient: _primary ? AppColors.saldoGradient : null,
        color: _primary ? null : AppColors.surfaceContainerLow,
        borderRadius: AppRadius.brLg,
        boxShadow: _primary ? AppShadows.level2 : AppShadows.level1,
        border: _primary ? null : AppShadows.hairlineBorder,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (_primary)
            const Positioned(
              right: -30,
              bottom: -40,
              child: Icon(Symbols.hexagon, size: 170, color: AppColors.whiteGlass),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.titleSm.copyWith(color: fg),
                      ),
                    ),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
                        decoration: BoxDecoration(
                          color: _primary ? AppColors.gold : AppColors.lightTeal,
                          borderRadius: AppRadius.brBase,
                        ),
                        child: Text(
                          badge!,
                          style: AppTypography.labelSm.copyWith(
                            color: _primary ? AppColors.onTertiaryContainer : AppColors.deepTeal,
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
                Text(saldoLabel, style: AppTypography.bodySm.copyWith(color: muted)),
                Row(
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          hidden ? 'Rp ••••••' : rupiah(saldo),
                          style: AppTypography.displayBalance.copyWith(color: fg),
                        ),
                      ),
                    ),
                    if (onToggleHidden != null)
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: hidden ? 'Lihat Saldo' : 'Sembunyikan Saldo',
                        onPressed: onToggleHidden,
                        icon: Icon(hidden ? Symbols.visibility_off : Symbols.visibility, color: muted),
                      ),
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
                            color: _primary ? AppColors.whiteGlass : AppColors.emeraldTint,
                            borderRadius: AppRadius.brFull,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Symbols.check_circle,
                                size: 14,
                                color: _primary ? AppColors.white : AppColors.darkEmerald,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                chip,
                                style: AppTypography.labelSm.copyWith(
                                  color: _primary ? AppColors.white : AppColors.darkEmerald,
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
                          background: _primary ? AppColors.white : AppColors.deepTeal,
                          foreground: _primary ? AppColors.deepTeal : AppColors.white,
                        ),
                      const Spacer(),
                      if (onDetail != null)
                        _PillButton(
                          label: 'Rincian',
                          trailingIcon: Symbols.arrow_forward,
                          onTap: onDetail,
                          background: _primary ? AppColors.whiteGlass : AppColors.white,
                          foreground: _primary ? AppColors.white : AppColors.deepTeal,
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
