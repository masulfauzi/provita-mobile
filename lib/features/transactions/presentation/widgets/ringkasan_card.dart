import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Ringkasan periode 2 × 2 (design.md §5.7): saldo awal, masuk, keluar, saldo
/// akhir. Mencakup seluruh periode, tidak terpengaruh filter dan pencarian.
class RingkasanCard extends StatelessWidget {
  const RingkasanCard({required this.ringkasan, required this.rentang, super.key});

  final RingkasanMutasi? ringkasan;
  final String rentang;

  @override
  Widget build(BuildContext context) {
    final r = ringkasan;
    String nilai(int? sen, {bool? masuk}) => switch (sen) {
      null => '…',
      _ when masuk != null && sen != 0 => rupiahSenSigned(sen, incoming: masuk),
      _ => rupiahSen(sen),
    };
    return ProvitaCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(rentang, style: AppTypography.bodySm),
          AppSpacing.gapSm,
          Row(
            children: [
              Expanded(
                child: _Kotak(label: 'SALDO AWAL', nilai: nilai(r?.saldoAwalSen)),
              ),
              AppSpacing.gapSm,
              Expanded(
                child: _Kotak(label: 'SALDO AKHIR', nilai: nilai(r?.saldoAkhirSen)),
              ),
            ],
          ),
          AppSpacing.gapSm,
          Row(
            children: [
              Expanded(
                child: _Kotak(
                  label: 'TOTAL MASUK',
                  nilai: nilai(r?.totalMasukSen, masuk: true),
                  warna: AppColors.successInk,
                  ikon: Symbols.south_west,
                ),
              ),
              AppSpacing.gapSm,
              Expanded(
                child: _Kotak(
                  label: 'TOTAL KELUAR',
                  nilai: nilai(r?.totalKeluarSen, masuk: false),
                  warna: AppColors.dangerInk,
                  ikon: Symbols.north_east,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Kotak extends StatelessWidget {
  const _Kotak({required this.label, required this.nilai, this.warna = AppColors.ink, this.ikon});

  final String label;
  final String nilai;
  final Color warna;
  final IconData? ikon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.gutter),
    decoration: const BoxDecoration(color: AppColors.canvas, borderRadius: AppRadius.brMd),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (ikon != null) ...[Icon(ikon, size: 14, color: warna), AppSpacing.gapXs],
            Flexible(child: Text(label, style: AppTypography.labelSm)),
          ],
        ),
        AppSpacing.gapXs,
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(nilai, style: AppTypography.amount.copyWith(color: warna)),
        ),
      ],
    ),
  );
}
