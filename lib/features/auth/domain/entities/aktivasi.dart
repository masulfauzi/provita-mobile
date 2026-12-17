import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/nasabah.dart';

/// Hasil langkah 1 aktivasi. [token] hanya disimpan di memori.
class HasilCekAktivasi {
  const HasilCekAktivasi({
    required this.nama,
    required this.jenis,
    required this.wajibWali,
    required this.token,
    required this.sisaWaktu,
    this.kelas,
  });

  final String nama;
  final String? kelas;
  final JenisNasabah jenis;

  /// Siswa wajib mengisi data orang tua/wali di langkah 2.
  final bool wajibWali;
  final String token;

  /// Dihitung terhadap jam server, sehingga jam perangkat yang meleset tidak
  /// membuat aktivasi dianggap habis.
  final Duration sisaWaktu;
}

/// Isian langkah 2 aktivasi.
class AktivasiInput {
  const AktivasiInput({
    required this.data,
    required this.noHp,
    required this.ulangiNoHp,
    required this.password,
    required this.ulangiPassword,
    required this.persetujuan,
  });

  final DataPribadi data;
  final String noHp;
  final String ulangiNoHp;
  final String password;
  final String ulangiPassword;
  final bool persetujuan;

  Map<String, dynamic> toJson(String token) => {
    'aktivasi_token': token,
    ...data.toJson(),
    'no_hp': noHp,
    'no_hp_confirmation': ulangiNoHp,
    'password': password,
    'password_confirmation': ulangiPassword,
    'persetujuan': persetujuan,
  };
}
