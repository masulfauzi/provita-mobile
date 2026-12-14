import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Ikon & warna transaksi berdasarkan kategori / nama ikon dari data.
abstract final class TransactionVisual {
  static const _named = <String, IconData>{
    'restaurant': Symbols.restaurant,
    'print': Symbols.print,
    'account_balance': Symbols.account_balance,
    'school': Symbols.school,
    'savings': Symbols.savings,
    'percent': Symbols.percent,
    'storefront': Symbols.storefront,
  };

  static IconData icon(Transaksi t) {
    final named = _named[t.ikon];
    if (named != null) return named;
    return t.masuk ? Symbols.arrow_downward : Symbols.arrow_upward;
  }

  static (Color, Color) colors(Transaksi t) {
    if (t.kategori == KategoriTransaksi.kasir && t.masuk) {
      return (AppColors.successSoft, AppColors.successInk);
    }
    if (t.kategori == KategoriTransaksi.kasir) return (AppColors.infoSoft, AppColors.infoInk);
    return t.masuk
        ? (AppColors.successSoft, AppColors.successInk)
        : (AppColors.dangerSoft, AppColors.dangerInk);
  }
}
