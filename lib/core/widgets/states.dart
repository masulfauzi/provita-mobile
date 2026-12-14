import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/buttons.dart';
import 'package:bank_provita/core/widgets/provita_card.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Kondisi kosong (design.md §5.13): ikon 48 px `subtle` di lingkaran
/// `hairline`, judul `titleMd`, keterangan `bodyMd` `muted`.
class EmptyState extends StatelessWidget {
  const new({
    required this.title,
    required this.message,
    this.icon = Symbols.receipt_long,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.onSecondary,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TintedIcon(
            icon: icon,
            size: 80,
            iconSize: 48,
            background: AppColors.hairline,
            foreground: AppColors.subtle,
          ),
          AppSpacing.gapMd,
          Text(title, style: AppTypography.titleMd, textAlign: TextAlign.center),
          AppSpacing.gapSm,
          Text(message, style: AppTypography.bodyMd, textAlign: TextAlign.center),
          if (actionLabel != null) ...[
            AppSpacing.gapLg,
            PrimaryButton(label: actionLabel!, onPressed: onAction, expanded: false),
          ],
          if (secondaryLabel != null) TextButton(onPressed: onSecondary, child: Text(secondaryLabel!)),
        ],
      ),
    );
  }
}

/// Kondisi gagal memuat: ikon `dangerInk`, pesan, tombol sekunder "Coba lagi".
class ErrorState extends StatelessWidget {
  const new({required this.error, this.onRetry, this.compact = false, super.key});

  final Object error;
  final VoidCallback? onRetry;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final failure = error is Failure ? error as Failure : Failure.unknown('$error');
    final isNetwork = failure.type == FailureType.network || failure.type == FailureType.timeout;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TintedIcon(
          icon: isNetwork ? Symbols.wifi_off : Symbols.error,
          size: compact ? 48 : 72,
          iconSize: compact ? 24 : 36,
          background: AppColors.dangerSoft,
          foreground: AppColors.dangerInk,
        ),
        AppSpacing.gapMd,
        Text(
          isNetwork ? 'Gagal Memuat Data' : 'Terjadi Kesalahan',
          style: AppTypography.titleMd,
          textAlign: TextAlign.center,
        ),
        AppSpacing.gapSm,
        Text(failure.message, style: AppTypography.bodyMd, textAlign: TextAlign.center),
        if (failure.code != null) ...[
          AppSpacing.gapSm,
          Text('Kode: ${failure.code}', style: AppTypography.bodySm.tnum),
        ],
        if (onRetry != null) ...[
          AppSpacing.gapMd,
          SecondaryButton(label: 'Coba lagi', icon: Symbols.refresh, onPressed: onRetry, expanded: false),
        ],
      ],
    );
    return Padding(
      padding: EdgeInsets.all(compact ? AppSpacing.md : AppSpacing.lg),
      child: Center(child: content),
    );
  }
}
