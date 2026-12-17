import 'package:bank_provita/core/dto/json_read.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/session.dart';

/// `Me` → [Nasabah].
Nasabah nasabahFromJson(Map<String, dynamic> json) => Nasabah(
  id: json.teks('id'),
  nama: json.teks('nama'),
  namaPanggilan: json.teksAtauNull('nama_panggilan') ?? '',
  jenis: JenisNasabah.fromKode(json['jenis_nasabah']),
  nis: json.teksAtauNull('nis') ?? '-',
  kelas: json.teksAtauNull('kelas'),
  noHp: json.teksAtauNull('no_hp') ?? '',
  nomorRekening: [for (final n in json['nomor_rekening'] as List? ?? const []) '$n'],
  loginTerakhir: json.waktuAtauNull('login_terakhir'),
);

/// `TokenNasabah` → [Session].
Session sessionFromJson(Map<String, dynamic> json) => Session(
  token: json.teks('token'),
  nasabah: nasabahFromJson(json.objek('nasabah')),
  kedaluwarsa: DateTime.tryParse(json.teksAtauNull('kedaluwarsa') ?? ''),
);

/// `Profil` (dengan atau tanpa `riwayat_login`) → [ProfilNasabah].
ProfilNasabah profilFromJson(Map<String, dynamic> json) => ProfilNasabah(
  nama: json.teks('nama'),
  nis: json.teksAtauNull('nis') ?? '-',
  kelas: json.teksAtauNull('kelas'),
  jenis: JenisNasabah.fromKode(json['jenis_nasabah']),
  noHp: json.teksAtauNull('no_hp') ?? '',
  data: DataPribadi.fromJson(json),
  riwayatLogin: [
    if (json['riwayat_login'] != null)
      for (final r in json.daftar('riwayat_login'))
        RiwayatLogin(
          waktu: r.waktu('waktu'),
          perangkat: r.teksAtauNull('perangkat'),
          ip: r.teksAtauNull('ip'),
        ),
  ],
);
