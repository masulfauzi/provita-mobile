import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';
import 'package:bank_provita/features/loans/domain/loan_calculator.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Simulasi plafon: slider, tenor, tujuan, estimasi angsuran.
class LoanSimulator extends StatefulWidget {
  const LoanSimulator({required this.settings, super.key});
  final LoanSettings settings;

  @override
  State<LoanSimulator> createState() => _LoanSimulatorState();
}

class _LoanSimulatorState extends State<LoanSimulator> {
  late int _plafon = widget.settings.plafonDefault;
  late int _tenor = widget.settings.tenorDefault;
  late String _tujuan = widget.settings.tujuan.first.id;

  static const Map<String, IconData> _icons = {
    'laptop_chromebook': Symbols.laptop_chromebook,
    'emergency': Symbols.emergency,
    'school': Symbols.school,
  };

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    final sim = hitungCicilan(plafon: _plafon, tenorBulan: _tenor, jasaPersenPerTahun: s.jasaPersenPerTahun);
    final steps = (s.plafonMax - s.plafonMin) ~/ s.plafonStep;

    return ProvitaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              TintedIcon(icon: Symbols.calculate, size: 40, iconSize: 20),
              AppSpacing.gapGutter,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Simulasi Plafon Awal', style: AppTypography.titleMd),
                    Text('Prakiraan cicilan bulanan ringan', style: AppTypography.bodySm),
                  ],
                ),
              ),
              StatusBadge(label: 'Pratinjau', tone: BadgeTone.warning),
            ],
          ),
          AppSpacing.gapMd,
          const Text('Tujuan Pembiayaan', style: AppTypography.labelSm),
          AppSpacing.gapSm,
          Row(
            children: [
              for (final t in s.tujuan)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Material(
                      color: _tujuan == t.id ? AppColors.primarySoftStrong : AppColors.canvas,
                      shape: RoundedRectangleBorder(
                        borderRadius: AppRadius.brMd,
                        side: BorderSide(color: _tujuan == t.id ? AppColors.primary : AppColors.outline),
                      ),
                      child: InkWell(
                        borderRadius: AppRadius.brMd,
                        onTap: () => setState(() => _tujuan = t.id),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutter),
                          child: Column(
                            children: [
                              Icon(_icons[t.ikon] ?? Symbols.category, color: AppColors.primary),
                              const SizedBox(height: 4),
                              Text(t.label, style: AppTypography.labelSm.copyWith(color: AppColors.ink)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          AppSpacing.gapMd,
          const Text('Estimasi Pinjaman', style: AppTypography.labelSm),
          Text(
            rupiah(_plafon),
            key: const ValueKey('loan-plafon'),
            style: AppTypography.balance.copyWith(fontSize: 28),
          ),
          Slider(
            key: const ValueKey('loan-slider'),
            value: _plafon.toDouble(),
            min: s.plafonMin.toDouble(),
            max: s.plafonMax.toDouble(),
            divisions: steps,
            label: rupiah(_plafon),
            onChanged: (v) => setState(() => _plafon = v.round()),
          ),
          Row(
            children: [
              Text(rupiah(s.plafonMin), style: AppTypography.labelSm),
              const Spacer(),
              Text('Maks ${rupiah(s.plafonMax)}', style: AppTypography.labelSm),
            ],
          ),
          AppSpacing.gapMd,
          const Text('Tenor', style: AppTypography.labelSm),
          AppSpacing.gapSm,
          Wrap(
            spacing: AppSpacing.sm,
            children: [
              for (final t in s.tenorBulan)
                ChoiceChip(
                  label: Text('$t bln'),
                  selected: _tenor == t,
                  labelStyle: AppTypography.labelMd.copyWith(
                    color: _tenor == t ? AppColors.primaryHover : AppColors.ink,
                  ),
                  onSelected: (_) => setState(() => _tenor = t),
                ),
            ],
          ),
          AppSpacing.gapMd,
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: const BoxDecoration(gradient: AppColors.saldoGradient, borderRadius: AppRadius.brMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Angsuran Terestimasi / Bulan',
                  style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      rupiah(sim.angsuran),
                      key: const ValueKey('loan-angsuran'),
                      style: AppTypography.headlineMd.copyWith(
                        color: AppColors.white,
                        fontFeatures: AppTypography.numericFeatures,
                      ),
                    ),
                    AppSpacing.gapSm,
                    Text(
                      'x $_tenor bln',
                      style: AppTypography.labelMd.copyWith(color: AppColors.primarySoftStrong),
                    ),
                  ],
                ),
                AppSpacing.gapXs,
                Text(
                  'Pokok ${rupiah(sim.pokokPerBulan)} + jasa ${rupiah(sim.jasaPerBulan)} '
                  '(${s.jasaPersenPerTahun.toStringAsFixed(s.jasaPersenPerTahun % 1 == 0 ? 0 : 1)}%/tahun flat)',
                  style: AppTypography.bodySm.copyWith(color: AppColors.whiteMuted),
                ),
                AppSpacing.gapSm,
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    _Chip(s.biayaAdmin == 0 ? '0% Biaya Admin' : 'Admin ${rupiah(s.biayaAdmin)}'),
                    const _Chip('Potong Payroll SMKN 2'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
    decoration: const BoxDecoration(color: AppColors.whiteGlass, borderRadius: AppRadius.brFull),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Symbols.check_circle, size: 14, color: AppColors.white),
        const SizedBox(width: 4),
        Text(label, style: AppTypography.labelSm.copyWith(color: AppColors.white)),
      ],
    ),
  );
}
