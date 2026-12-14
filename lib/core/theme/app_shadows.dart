import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:flutter/painting.dart';

/// Bayangan halus berbasis `ink` (design.md §4.3).
/// Jangan memakai `elevation` Material pada kartu.
abstract final class AppShadows {
  /// Kartu standar.
  static const card = [
    BoxShadow(color: Color(0x0A0F172A), offset: Offset(0, 1), blurRadius: 3),
    BoxShadow(color: Color(0x080F172A), offset: Offset(0, 4), blurRadius: 12),
  ];

  /// Kartu ditekan, kartu saldo, tombol QRIS melayang.
  static const raised = [
    BoxShadow(color: Color(0x0F0F172A), offset: Offset(0, 4), blurRadius: 6, spreadRadius: -1),
    BoxShadow(color: Color(0x0D0F172A), offset: Offset(0, 10), blurRadius: 20, spreadRadius: -3),
  ];

  /// Menu & popover.
  static const pop = [
    BoxShadow(color: Color(0x140F172A), offset: Offset(0, 10), blurRadius: 25, spreadRadius: -5),
    BoxShadow(color: Color(0x0A0F172A), offset: Offset(0, 8), blurRadius: 10, spreadRadius: -6),
  ];

  /// Dialog & bottom sheet.
  static const modal = [
    BoxShadow(color: Color(0x400F172A), offset: Offset(0, 25), blurRadius: 50, spreadRadius: -12),
  ];

  /// Garis kartu standar: 1 px `outline`.
  static const cardBorder = Border.fromBorderSide(BorderSide(color: AppColors.outline));
}
