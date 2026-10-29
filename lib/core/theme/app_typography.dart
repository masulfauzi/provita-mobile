import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Skala tipografi Plus Jakarta Sans dari DESIGN.md.
/// Letter spacing `em` dikonversi ke px: em × fontSize.
abstract final class AppTypography {
  static const fontFamily = 'PlusJakartaSans';

  /// Angka uang & saldo: tabular + lining figures.
  static const numericFeatures = [FontFeature.tabularFigures(), FontFeature.liningFigures()];

  static const displayBalance = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.64,
    fontFeatures: numericFeatures,
    color: AppColors.slate900,
  );

  static const headlineLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.36,
    color: AppColors.slate900,
  );

  static const headlineMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.slate900,
  );

  static const titleSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    color: AppColors.slate900,
  );

  static const bodyMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    color: AppColors.slate600,
  );

  static const bodySm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.12,
    color: AppColors.slate600,
  );

  static const labelMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.13,
    color: AppColors.slate900,
  );

  static const labelSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.22,
    color: AppColors.slate600,
  );

  static const numericKeypad = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w600,
    fontFeatures: numericFeatures,
    color: AppColors.slate900,
  );

  /// Nominal di daftar transaksi / ringkasan.
  static final TextStyle amount = titleSm.copyWith(
    fontFeatures: numericFeatures,
    fontWeight: FontWeight.w700,
  );

  static TextTheme get textTheme => TextTheme(
    displaySmall: displayBalance,
    headlineLarge: headlineLg,
    headlineMedium: headlineMd,
    headlineSmall: headlineMd,
    titleLarge: headlineMd,
    titleMedium: titleSm,
    titleSmall: titleSm,
    bodyLarge: bodyMd.copyWith(fontSize: 16, height: 24 / 16),
    bodyMedium: bodyMd,
    bodySmall: bodySm,
    labelLarge: labelMd.copyWith(fontSize: 14),
    labelMedium: labelMd,
    labelSmall: labelSm,
  );
}
