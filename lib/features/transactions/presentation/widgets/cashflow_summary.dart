import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class CashflowSummary extends StatelessWidget {
  const CashflowSummary({required this.ringkasan, required this.periode, super.key});

  final RingkasanArusKas? ringkasan;
  final String periode;

  @override
  Widget build(BuildContext context) {
    return ProvitaCard(
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Symbols.analytics, size: 18, color: AppColors.deepTeal),
              AppSpacing.gapXs,
              const Expanded(child: Text('Ringkasan Arus Kas', style: AppTypography.labelMd)),
              StatusBadge(label: periode, tone: BadgeTone.info),
            ],
          ),
          AppSpacing.gapGutter,
          Row(
            children: [
              Expanded(
                child: _Tile(
                  label: 'Pemasukan',
                  value: ringkasan == null ? '…' : rupiahSigned(ringkasan!.pemasukan, incoming: true),
                  icon: Symbols.arrow_downward,
                  background: AppColors.emeraldTint,
                  foreground: AppColors.darkEmerald,
                ),
              ),
              AppSpacing.gapSm,
              Expanded(
                child: _Tile(
                  label: 'Pengeluaran',
                  value: ringkasan == null ? '…' : rupiahSigned(ringkasan!.pengeluaran, incoming: false),
                  icon: Symbols.arrow_upward,
                  background: AppColors.dangerTint,
                  foreground: AppColors.danger,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.value,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.gutter),
    decoration: const BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: AppRadius.brMd),
    child: Row(
      children: [
        TintedIcon(icon: icon, background: background, foreground: foreground, size: 32, iconSize: 18),
        AppSpacing.gapSm,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTypography.bodySm),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(value, style: AppTypography.amount.copyWith(color: foreground)),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
