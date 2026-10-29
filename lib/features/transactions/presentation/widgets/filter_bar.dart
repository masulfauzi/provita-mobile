import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/features/transactions/domain/entities/mutasi_filter.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Chip filter: Semua / Masuk / Keluar / kategori.
class FilterChips extends StatelessWidget {
  const FilterChips({required this.filter, required this.onArah, required this.onKategori, super.key});

  final MutasiFilter filter;
  final ValueChanged<ArahTransaksi?> onArah;
  final ValueChanged<KategoriTransaksi?> onKategori;

  @override
  Widget build(BuildContext context) {
    Widget chip(String key, String label, bool selected, VoidCallback onTap, {Widget? leading}) => Padding(
      padding: const EdgeInsets.only(right: AppSpacing.sm),
      child: FilterChip(
        key: ValueKey('filter-$key'),
        label: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading, const SizedBox(width: 4)],
            Text(label),
          ],
        ),
        selected: selected,
        onSelected: (_) => onTap(),
        labelStyle: AppTypography.labelMd.copyWith(color: selected ? AppColors.white : AppColors.slate900),
      ),
    );

    Widget dot(Color c) => Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: c, shape: BoxShape.circle),
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.screen,
      child: Row(
        children: [
          chip('semua', 'Semua', filter.arah == null && filter.kategori == null, () => onArah(null)),
          chip(
            'masuk',
            'Masuk (+)',
            filter.arah == ArahTransaksi.masuk,
            () => onArah(filter.arah == ArahTransaksi.masuk ? null : ArahTransaksi.masuk),
            leading: dot(AppColors.emerald),
          ),
          chip(
            'keluar',
            'Keluar (-)',
            filter.arah == ArahTransaksi.keluar,
            () => onArah(filter.arah == ArahTransaksi.keluar ? null : ArahTransaksi.keluar),
            leading: dot(AppColors.danger),
          ),
          for (final k in KategoriTransaksi.values)
            chip(
              k.name,
              k.label,
              filter.kategori == k,
              () => onKategori(filter.kategori == k ? null : k),
              leading: Icon(
                switch (k) {
                  KategoriTransaksi.qris => Symbols.qr_code_2,
                  KategoriTransaksi.transfer => Symbols.swap_horiz,
                  KategoriTransaksi.kasir => Symbols.school,
                },
                size: 16,
                color: filter.kategori == k ? AppColors.white : AppColors.slate600,
              ),
            ),
        ],
      ),
    );
  }
}
