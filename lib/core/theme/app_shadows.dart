import 'package:flutter/painting.dart';

/// Bayangan bertint (DESIGN.md › Elevation & Depth).
abstract final class AppShadows {
  /// Level 1 — kartu & item daftar.
  static const level1 = [
    BoxShadow(color: Color(0x0D0F172A), offset: Offset(0, 4), blurRadius: 16, spreadRadius: -2),
    BoxShadow(color: Color(0x080F172A), offset: Offset(0, 2), blurRadius: 6, spreadRadius: -1),
  ];

  /// Level 2 — tombol QRIS melayang & FAB, bayangan teal.
  static const level2 = [
    BoxShadow(color: Color(0x590F766E), offset: Offset(0, 8), blurRadius: 20, spreadRadius: -4),
  ];

  /// Level 3 — bottom sheet.
  static const level3 = [
    BoxShadow(color: Color(0x1F0F172A), offset: Offset(0, -8), blurRadius: 24, spreadRadius: -4),
  ];

  /// Garis tipis pendamping level 1: 1px rgba(15, 23, 42, 0.05).
  static const hairlineBorder = Border.fromBorderSide(BorderSide(color: Color(0x0D0F172A)));
}
