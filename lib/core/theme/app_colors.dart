import 'package:flutter/painting.dart';

/// Token warna dari `design/stitch/bank_provita_design_system/DESIGN.md`.
/// Semua warna di `features/` wajib lewat kelas ini.
abstract final class AppColors {
  // Material 3 tokens.
  static const surface = Color(0xFFFAF8FF);
  static const surfaceDim = Color(0xFFD2D9F4);
  static const surfaceBright = Color(0xFFFAF8FF);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceContainerLow = Color(0xFFF2F3FF);
  static const surfaceContainer = Color(0xFFEAEDFF);
  static const surfaceContainerHigh = Color(0xFFE2E7FF);
  static const surfaceContainerHighest = Color(0xFFDAE2FD);
  static const onSurface = Color(0xFF131B2E);
  static const onSurfaceVariant = Color(0xFF3E4947);
  static const inverseSurface = Color(0xFF283044);
  static const inverseOnSurface = Color(0xFFEEF0FF);
  static const outline = Color(0xFF6E7977);
  static const outlineVariant = Color(0xFFBDC9C6);
  static const surfaceTint = Color(0xFF006A63);
  static const primary = Color(0xFF005C55);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF0F766E);
  static const onPrimaryContainer = Color(0xFFA3FAEF);
  static const inversePrimary = Color(0xFF80D5CB);
  static const secondary = Color(0xFF006C49);
  static const onSecondary = Color(0xFFFFFFFF);
  static const secondaryContainer = Color(0xFF6CF8BB);
  static const onSecondaryContainer = Color(0xFF00714D);
  static const tertiary = Color(0xFF735C00);
  static const onTertiary = Color(0xFFFFFFFF);
  static const tertiaryContainer = Color(0xFFCEA700);
  static const onTertiaryContainer = Color(0xFF4E3E00);
  static const error = Color(0xFFBA1A1A);
  static const onError = Color(0xFFFFFFFF);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);
  static const primaryFixed = Color(0xFF9CF2E8);
  static const primaryFixedDim = Color(0xFF80D5CB);
  static const secondaryFixed = Color(0xFF6FFBBE);
  static const secondaryFixedDim = Color(0xFF4EDEA3);
  static const tertiaryFixed = Color(0xFFFFE083);
  static const tertiaryFixedDim = Color(0xFFEEC200);
  static const background = Color(0xFFFAF8FF);
  static const onBackground = Color(0xFF131B2E);
  static const surfaceVariant = Color(0xFFDAE2FD);

  // Warna merek.
  static const deepTeal = Color(0xFF0F766E);
  static const darkTeal = Color(0xFF115E59);
  static const lightTeal = Color(0xFFCCFBF1);
  static const emerald = Color(0xFF10B981);
  static const darkEmerald = Color(0xFF047857);
  static const emeraldTint = Color(0xFFD1FAE5);
  static const gold = Color(0xFFFACC15);
  static const amber = Color(0xFFF59E0B);
  static const amberTint = Color(0xFFFEF3C7);
  static const danger = Color(0xFFEF4444);
  static const dangerTint = Color(0xFFFEE2E2);
  static const indigoTint = Color(0xFFE0E7FF);
  static const indigo = Color(0xFF4F46E5);

  // Slate.
  static const white = Color(0xFFFFFFFF);
  static const slate50 = Color(0xFFF8FAFC);
  static const slate100 = Color(0xFFF1F5F9);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate400 = Color(0xFF94A3B8);
  static const slate600 = Color(0xFF475569);
  static const slate900 = Color(0xFF0F172A);

  /// Garis tipis kartu: rgba(15, 23, 42, 0.06).
  static const hairline = Color(0x0F0F172A);

  /// Scrim bottom sheet: rgba(15, 23, 42, 0.45).
  static const scrim = Color(0x730F172A);

  /// Isi chip semi-transparan di atas kartu saldo: rgba(255,255,255,0.15).
  static const whiteGlass = Color(0x26FFFFFF);
  static const whiteMuted = Color(0xB3FFFFFF);
  static const transparent = Color(0x00000000);

  /// Latar gelap pemindai kamera.
  static const scannerBackdrop = Color(0xCC0F172A);

  static const saldoGradient = LinearGradient(
    // 135 derajat: kiri-atas → kanan-bawah.
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deepTeal, darkTeal],
  );
}
