import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Gaya visual per produk rekening (design.md §2.4).
/// Berjangka berwarna ungu agar tidak tertukar dengan Reguler.
class ProductStyle {
  const new({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.accent,
  });

  final IconData icon;

  /// Latar kotak ikon 40×40.
  final Color iconBackground;
  final Color iconColor;

  /// Garis aksen atas kartu & isi progress bar.
  final Color accent;

  static const reguler = ProductStyle(
    icon: Symbols.account_balance_wallet,
    iconBackground: AppColors.primarySoftStrong,
    iconColor: AppColors.primaryHover,
    accent: AppColors.primary,
  );

  static const berjangka = ProductStyle(
    icon: Symbols.event_repeat,
    iconBackground: AppColors.unguSoft,
    iconColor: AppColors.unguInk,
    accent: AppColors.unguInk,
  );

  static const deposito = ProductStyle(
    icon: Symbols.account_balance,
    iconBackground: AppColors.warningSoft,
    iconColor: AppColors.warningInk,
    accent: AppColors.warningInk,
  );

  static const lainnya = ProductStyle(
    icon: Symbols.account_balance_wallet,
    iconBackground: AppColors.hairline,
    iconColor: AppColors.muted,
    accent: AppColors.muted,
  );

  static ProductStyle of(JenisRekening? jenis) => switch (jenis) {
    JenisRekening.reguler => reguler,
    JenisRekening.berjangka => berjangka,
    JenisRekening.deposito => deposito,
    JenisRekening.lainnya || null => lainnya,
  };
}
