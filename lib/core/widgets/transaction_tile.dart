import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/provita_card.dart';
import 'package:bank_provita/core/widgets/status_badge.dart';
import 'package:bank_provita/core/widgets/transaction_icons.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Baris transaksi: ikon masuk hijau / keluar merah, nominal rata kanan.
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
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.gutter),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TintedIcon(
              icon: TransactionVisual.icon(t),
              background: bg,
              foreground: fg,
              size: 44,
              iconSize: 22,
            ),
            AppSpacing.gapGutter,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.judul, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTypography.titleSm),
                  if (compact)
                    Text(
                      '${waktuSingkat(t.waktu)} • ${t.metode.isEmpty ? t.keterangan : t.metode}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySm.copyWith(color: AppColors.slate400),
                    )
                  else ...[
                    if (t.keterangan.isNotEmpty)
                      Text(
                        t.keterangan,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySm,
                      ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          '${jam(t.waktu)} WIB',
                          style: AppTypography.bodySm.copyWith(
                            color: AppColors.slate400,
                            fontFeatures: AppTypography.numericFeatures,
                          ),
                        ),
                        if (t.label.isNotEmpty) ...[
                          AppSpacing.gapSm,
                          Flexible(
                            child: StatusBadge(
                              label: t.label,
                              tone: switch (t.kategori) {
                                KategoriTransaksi.qris => BadgeTone.success,
                                KategoriTransaksi.transfer => BadgeTone.brand,
                                KategoriTransaksi.kasir => BadgeTone.info,
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
            AppSpacing.gapSm,
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  rupiahSigned(t.nominal, incoming: t.masuk),
                  style: AppTypography.amount.copyWith(
                    fontSize: 15,
                    color: t.masuk ? AppColors.darkEmerald : AppColors.slate900,
                  ),
                ),
                const SizedBox(height: 4),
                _StatusLine(status: t.status),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusLine extends StatelessWidget {
  const new({required this.status});
  final StatusTransaksi status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      StatusTransaksi.berhasil || StatusTransaksi.lunas => (Symbols.check_circle, AppColors.emerald),
      StatusTransaksi.terverifikasi => (Symbols.verified, AppColors.deepTeal),
      StatusTransaksi.diproses => (Symbols.schedule, AppColors.amber),
      StatusTransaksi.gagal => (Symbols.cancel, AppColors.danger),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color, fill: 1),
        const SizedBox(width: 2),
        Text(status.label, style: AppTypography.labelSm.copyWith(color: color)),
      ],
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
          if (trailing != null)
            Text(trailing!, style: AppTypography.labelSm.copyWith(color: AppColors.slate400)),
        ],
      ),
    );
  }
}
