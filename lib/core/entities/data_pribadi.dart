import 'package:bank_provita/core/entities/nasabah.dart';

/// Nama field data pribadi di API, sekaligus kunci error validasi (`errors.<field>`).
abstract final class FieldPribadi {
  static const tempatLahir = 'tempat_lahir';
  static const tanggalLahir = 'tanggal_lahir';
  static const jenisKelamin = 'jenis_kelamin';
  static const alamatJalan = 'alamat_jalan';
  static const rt = 'rt';
  static const rw = 'rw';
  static const kelurahan = 'kelurahan';
  static const kecamatan = 'kecamatan';
  static const kota = 'kota';
  static const kodePos = 'kode_pos';
  static const email = 'email';
  static const waliNama = 'wali_nama';
  static const waliHubungan = 'wali_hubungan';
  static const waliHp = 'wali_hp';

  /// Urutan tampil di formulir.
  static const List<String> semua = [
    tempatLahir, tanggalLahir, jenisKelamin, alamatJalan, rt, rw, kelurahan, //
    kecamatan, kota, kodePos, email, waliNama, waliHubungan, waliHp,
  ];
}

/// Data pribadi nasabah, dipakai aktivasi dan ubah profil. Nilai disimpan per
/// nama field API; field kosong bernilai `null`.
class DataPribadi {
  const new(this.nilai);

  factory fromJson(Map<String, dynamic> json) =>
      DataPribadi({for (final f in FieldPribadi.semua) f: _teks(json[f])});

  final Map<String, String?> nilai;

  String? operator [](String field) => nilai[field];

  Map<String, dynamic> toJson() => {for (final f in FieldPribadi.semua) f: nilai[f]};

  static String? _teks(Object? v) {
    final s = v?.toString().trim() ?? '';
    return s.isEmpty ? null : s;
  }
}

/// `GET /nasabah/profil`.
class ProfilNasabah {
  const new({
    required this.nama,
    required this.nis,
    required this.jenis,
    required this.noHp,
    required this.data,
    this.kelas,
    this.riwayatLogin = const [],
  });

  final String nama;
  final String nis;
  final JenisNasabah jenis;
  final String noHp;
  final String? kelas;
  final DataPribadi data;

  /// Maksimal 10 login terbaru.
  final List<RiwayatLogin> riwayatLogin;
}

class RiwayatLogin {
  const new({required this.waktu, this.perangkat, this.ip});
  final DateTime waktu;
  final String? perangkat;
  final String? ip;
}
