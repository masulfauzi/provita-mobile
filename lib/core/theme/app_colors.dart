import 'package:flutter/painting.dart';

/// Token warna Bank Provita, mengikuti `design.md` (sumber: web
/// `src/core/theme/main.css`). Semua warna di `features/` wajib lewat kelas ini.
///
/// Aturan: teks di atas latar putih selalu memakai varian `...Ink`.
/// `success`/`danger` versi terang hanya untuk bentuk (garis, batang, titik).
abstract final class AppColors {
  // Merek (biru laut – biru langit).
  static const primary = Color(0xFF0369A1);
  static const primaryHover = Color(0xFF075985);
  static const primaryActive = Color(0xFF0C4A6E);
  static const primaryContainer = Color(0xFF082F49);
  static const onPrimary = Color(0xFFFFFFFF);
  static const onPrimaryContainer = Color(0xFFBAE6FD);
  static const primarySoft = Color(0xFFF0F9FF);
  static const primarySoftStrong = Color(0xFFE0F2FE);
  static const aksen = Color(0xFF38BDF8);

  // Semantik.
  static const success = Color(0xFF10B981);
  static const successInk = Color(0xFF047857);
  static const successSoft = Color(0xFFECFDF5);
  static const danger = Color(0xFFF43F5E);
  static const dangerInk = Color(0xFFBE123C);
  static const dangerSoft = Color(0xFFFFF1F2);
  static const warning = Color(0xFFF59E0B);
  static const warningInk = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFFFBEB);
  static const infoInk = Color(0xFF0369A1);
  static const infoSoft = Color(0xFFF0F9FF);
  static const unguInk = Color(0xFF6D28D9);
  static const unguSoft = Color(0xFFF5F3FF);

  // Netral.
  static const canvas = Color(0xFFF8FAFC);
  static const card = Color(0xFFFFFFFF);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const subtle = Color(0xFF94A3B8);
  static const outline = Color(0xFFE2E8F0);
  static const outlineStrong = Color(0xFFCBD5E1);
  static const hairline = Color(0xFFF1F5F9);

  // Pembantu (bukan palet).
  static const white = Color(0xFFFFFFFF);
  static const transparent = Color(0x00000000);

  /// Warna dasar semua bayangan.
  static const shadow = Color(0xFF0F172A);

  /// Scrim bottom sheet & dialog: ink 45 %.
  static const scrim = Color(0x730F172A);

  /// Latar gelap pemindai kamera: ink 80 %.
  static const scannerBackdrop = Color(0xCC0F172A);

  /// Putih transparan di atas kartu saldo / panel gelap.
  static const whiteGlass = Color(0x1AFFFFFF); // 10 %: tombol mata, chip
  static const whiteSubtle = Color(0x14FFFFFF); // 8 %: kotak rincian
  static const white60 = Color(0x99FFFFFF); // 60 %: label eyebrow
  static const whiteMuted = Color(0xB3FFFFFF); // 70 %: teks sekunder

  // Gradien.
  /// Kartu Total saldo & kartu saldo detail rekening.
  static const saldoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryHover, primaryContainer],
  );

  /// Splash & header login.
  static const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryHover, primaryContainer],
  );

  /// Latar layar login & aktivasi.
  static const loginBackground = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primarySoft, canvas],
  );
}
