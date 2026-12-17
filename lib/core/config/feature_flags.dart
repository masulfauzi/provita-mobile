import 'package:bank_provita/core/config/env_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Saklar fitur. Fitur yang mati tidak punya route (deep link berakhir di
/// halaman "tidak ditemukan"), tombol, tab, menu, maupun teks onboarding.
///
/// Nilai bawaan = rilis pertama yang hanya baca: semua fitur tanpa dukungan
/// backend mati. [simulasi] menyalakan semuanya untuk demo dengan data mock.
class FeatureFlags {
  const new({
    this.qris = false,
    this.qrSaya = false,
    this.transfer = false,
    this.pinjamAlat = false,
    this.pinjaman = false,
    this.notifikasi = false,
    this.pengumuman = false,
    this.pin = false,
    this.limit = false,
    this.perangkat = false,
  });

  const new simulasi()
    : this(
        qris: true,
        qrSaya: true,
        transfer: true,
        pinjamAlat: true,
        pinjaman: true,
        notifikasi: true,
        pengumuman: true,
        pin: true,
        limit: true,
        perangkat: true,
      );

  /// Bayar QRIS: pemindai kamera dan tombol tengah bottom nav.
  final bool qris;
  final bool qrSaya;
  final bool transfer;
  final bool pinjamAlat;
  final bool pinjaman;
  final bool notifikasi;
  final bool pengumuman;

  /// PIN transaksi 6 digit.
  final bool pin;
  final bool limit;
  final bool perangkat;

  /// Halaman "Segera Hadir" hanya untuk fitur simulasi yang belum jadi.
  bool get segeraHadir => transfer || pinjamAlat;
}

final featureFlagsProvider = Provider<FeatureFlags>(
  (ref) => ref.watch(envProvider).fiturSimulasi ? const FeatureFlags.simulasi() : const FeatureFlags(),
);
