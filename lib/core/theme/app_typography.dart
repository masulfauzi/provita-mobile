import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Skala tipografi Plus Jakarta Sans (design.md §3).
/// `height` = tinggi baris ÷ ukuran; letter spacing em × ukuran (px).
abstract final class AppTypography {
  static const fontFamily = 'PlusJakartaSans';

  /// Nominal, nomor rekening, jam: angka tabular.
  static const numericFeatures = [FontFeature.tabularFigures(), FontFeature.liningFigures()];

  static const display = TextStyle(
    fontFamily: fontFamily,
    fontSize: 40,
    height: 48 / 40,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  /// Angka besar (Total saldo di HP).
  static const headlineLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.64,
    color: AppColors.ink,
  );

  /// `headlineLg` dengan angka tabular — nominal saldo besar.
  static const balance = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.64,
    fontFeatures: numericFeatures,
    color: AppColors.ink,
  );

  /// Judul layar.
  static const headlineMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.24,
    color: AppColors.ink,
  );

  /// Judul seksi & dialog.
  static const headlineSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
    color: AppColors.ink,
  );

  /// Saldo di kartu ringkasan.
  static const metric = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    height: 36 / 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.56,
    fontFeatures: numericFeatures,
    color: AppColors.ink,
  );

  /// Nama transaksi, nama produk.
  static const titleMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.08,
    color: AppColors.ink,
  );

  static const bodyLg = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
  );

  /// Teks default (warna sekunder `muted`; pakai `.copyWith(color: ink)` untuk isi utama).
  static const bodyMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );

  /// Keterangan, tanggal, hint.
  static const bodySm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );

  /// Label input, label tab bawah.
  static const labelMd = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 16 / 13,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.26,
    color: AppColors.ink,
  );

  /// Eyebrow — tulis teksnya dengan HURUF KAPITAL.
  static const labelSm = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.44,
    color: AppColors.muted,
  );

  static const numericKeypad = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w600,
    fontFeatures: numericFeatures,
    color: AppColors.ink,
  );

  /// Nominal di daftar transaksi / ringkasan.
  static const amount = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.08,
    fontFeatures: numericFeatures,
    color: AppColors.ink,
  );

  static TextTheme get textTheme => const TextTheme(
    displayLarge: display,
    displayMedium: display,
    displaySmall: headlineLg,
    headlineLarge: headlineLg,
    headlineMedium: headlineMd,
    headlineSmall: headlineSm,
    titleLarge: headlineSm,
    titleMedium: titleMd,
    titleSmall: titleMd,
    bodyLarge: bodyLg,
    bodyMedium: bodyMd,
    bodySmall: bodySm,
    labelLarge: labelMd,
    labelMedium: labelMd,
    labelSmall: labelSm,
  );
}

extension AngkaTabular on TextStyle {
  /// Angka tabular untuk nominal, nomor rekening, dan jam.
  TextStyle get tnum => copyWith(fontFeatures: AppTypography.numericFeatures);
}
