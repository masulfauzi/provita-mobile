import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/provita_card.dart';
import 'package:bank_provita/core/widgets/transaction_icons.dart';
import 'package:flutter/material.dart';

/// Baris transaksi (design.md §5.6): ikon lingkaran 40 px, masuk hijau /
/// keluar merah, nominal tabular rata kanan dengan tanda `+` / `−`.
class TransactionTile extends StatelessWidget {
  const new({required this.transaksi, this.onTap, this.compact = false, super.key});

  final Transaksi transaksi;
  final VoidCallback? onTap;

  /// Mode ringkas (beranda): subjudul berisi waktu relatif.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = transaksi;
    final (bg, fg) = TransactionVisual.colors(t);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TintedIcon(
              icon: TransactionVisual.icon(t),
              background: bg,
              foreground: fg,
              size: 40,
              iconSize: 20,
            ),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.judul, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTypography.titleMd),
                  Text(
                    [
                      if (compact) waktuSingkat(t.waktu) else '${jam(t.waktu)} WIB',
                      // Jangan mengulang judul yang sama dengan nama kategori.
                      if (t.kategori.label.toLowerCase() != t.judul.toLowerCase()) t.kategori.label,
                    ].join(' • '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySm.tnum,
                  ),
                ],
              ),
            ),
            AppSpacing.gapSm,
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  rupiahSenSigned(t.nominalSen, incoming: t.masuk),
                  style: AppTypography.amount.copyWith(
                    color: t.masuk ? AppColors.successInk : AppColors.dangerInk,
                  ),
                ),
                if (!compact && t.saldoSetelahSen != null)
                  Text('Saldo ${rupiahSen(t.saldoSetelahSen!)}', style: AppTypography.bodySm.tnum),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Header grup tanggal: "Hari ini", "Kemarin", "24 Okt 2024".
class TransactionGroupHeader extends StatelessWidget {
  const new({required this.title, this.trailing, super.key});
  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.sm),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTypography.labelMd)),
          if (trailing != null) Text(trailing!, style: AppTypography.labelSm),
        ],
      ),
    );
  }
}
