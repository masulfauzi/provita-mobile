import 'package:flutter/widgets.dart';

/// Grid 8pt dengan langkah mikro 4pt.
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const gutter = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;

  /// Margin samping layar 16 px.
  static const screen = EdgeInsets.symmetric(horizontal: md);

  /// Jarak antar modul 24 px.
  static const section = SizedBox(height: lg);

  static const gapXs = SizedBox(width: xs, height: xs);
  static const gapSm = SizedBox(width: sm, height: sm);
  static const gapGutter = SizedBox(width: gutter, height: gutter);
  static const gapMd = SizedBox(width: md, height: md);
  static const gapLg = SizedBox(width: lg, height: lg);
  static const gapXl = SizedBox(width: xl, height: xl);
}

abstract final class AppRadius {
  static const sm = 4.0;
  static const base = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const full = 9999.0;

  static const brSm = BorderRadius.all(Radius.circular(sm));
  static const brBase = BorderRadius.all(Radius.circular(base));
  static const brMd = BorderRadius.all(Radius.circular(md));
  static const brLg = BorderRadius.all(Radius.circular(lg));
  static const brXl = BorderRadius.all(Radius.circular(xl));
  static const brFull = BorderRadius.all(Radius.circular(full));
  static const sheetTop = BorderRadius.vertical(top: Radius.circular(xl));
}
