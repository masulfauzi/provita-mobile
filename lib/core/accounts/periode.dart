import 'package:bank_provita/core/utils/formatters.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

/// Rentang tanggal mutasi, kedua ujungnya termasuk. Server menolak rentang di
/// atas 3 bulan.
@immutable
class Periode {
  const new({required this.dari, required this.sampai, this.nama});

  /// Satu bulan kalender; bulan berjalan berakhir hari ini.
  factory bulan(DateTime bulan, {required DateTime hariIni}) {
    final akhir = DateTime(bulan.year, bulan.month + 1, 0);
    return Periode(
      dari: DateTime(bulan.year, bulan.month),
      sampai: akhir.isAfter(hariIni) ? _tanggal(hariIni) : akhir,
      nama: DateFormat('MMMM y', 'id_ID').format(bulan),
    );
  }

  factory tigaBulanTerakhir(DateTime hariIni) =>
      Periode(dari: batasAwal(hariIni), sampai: _tanggal(hariIni), nama: '3 bulan terakhir');

  static const maksBulan = 3;

  final DateTime dari;
  final DateTime sampai;
  final String? nama;

  /// Tanggal paling awal yang boleh dipasangkan dengan [sampai], seperti
  /// `subMonthsNoOverflow(3)` di server (31 Mei → 28/29 Februari).
  static DateTime batasAwal(DateTime sampai) {
    final akhirBulan = DateTime(sampai.year, sampai.month - maksBulan + 1, 0).day;
    return DateTime(sampai.year, sampai.month - maksBulan, sampai.day > akhirBulan ? akhirBulan : sampai.day);
  }

  bool get melebihiBatas => dari.isBefore(batasAwal(sampai));

  String get rentang => '${tanggal(dari)} – ${tanggal(sampai)}';
  String get label => nama ?? rentang;

  static DateTime _tanggal(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  bool operator ==(Object other) => other is Periode && other.dari == dari && other.sampai == sampai;

  @override
  int get hashCode => Object.hash(dari, sampai);
}
