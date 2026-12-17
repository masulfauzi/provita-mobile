import 'package:bank_provita/core/dto/json_read.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';

/// `HasilCekAktivasi`. [jamServer] dari header `Date` respons.
HasilCekAktivasi hasilCekFromJson(Map<String, dynamic> json, {required DateTime jamServer}) {
  final sisa = DateTime.parse(json.teks('berlaku_sampai')).difference(jamServer);
  return HasilCekAktivasi(
    nama: json.teks('nama'),
    kelas: json.teksAtauNull('kelas'),
    jenis: JenisNasabah.fromKode(json['jenis_nasabah']),
    wajibWali: json['wajib_wali'] == true,
    token: json.teks('aktivasi_token'),
    sisaWaktu: sisa.isNegative ? Duration.zero : sisa,
  );
}
