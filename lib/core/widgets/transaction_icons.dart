import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Ikon kategori (design.md §5.6) & warna arah transaksi.
abstract final class TransactionVisual {
  static IconData kategori(KategoriTransaksi k) => switch (k) {
    KategoriTransaksi.setoranTunai => Symbols.south_west,
    KategoriTransaksi.penarikanTunai => Symbols.north_east,
    KategoriTransaksi.bunga => Symbols.percent,
    KategoriTransaksi.biayaAdmin => Symbols.receipt_long,
    KategoriTransaksi.pindahBuku => Symbols.swap_horiz,
    KategoriTransaksi.penutupan => Symbols.lock,
    KategoriTransaksi.koreksi => Symbols.replay,
    KategoriTransaksi.lainnya => Symbols.payments,
  };

  static IconData icon(Transaksi t) => kategori(t.kategori);

  static (Color, Color) colors(Transaksi t) {
    // Warna mengikuti arah uang (design.md §1.2): masuk hijau, keluar merah.
    return t.masuk
        ? (AppColors.successSoft, AppColors.successInk)
        : (AppColors.dangerSoft, AppColors.dangerInk);
  }
}
