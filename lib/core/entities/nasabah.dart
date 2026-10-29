import 'package:freezed_annotation/freezed_annotation.dart';

part 'nasabah.freezed.dart';
part 'nasabah.g.dart';

enum Peran {
  siswa('Siswa'),
  guru('Guru / Staf');

  new(this.label);
  final String label;
}

/// Nasabah Bank Provita. Satu nasabah bisa memiliki banyak rekening.
@freezed
abstract class Nasabah with _$Nasabah {
  const factory({
    required String id,
    required String nama,
    required Peran peran,
    required String nomorNasabah,

    /// NIS/NISN untuk siswa, NIP untuk guru/staf.
    required String nomorInduk,
    @Default('SMK Negeri 2 Semarang') String sekolah,

    /// Kelas siswa ("X RPL 1") atau jabatan guru.
    String? kelas,
    DateTime? tanggalLahir,
    String? telepon,
  }) = _Nasabah;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$NasabahFromJson(json);

  String get namaDepan => nama.split(' ').length > 1 ? nama.split(' ')[1] : nama;
}
