import 'package:freezed_annotation/freezed_annotation.dart';

part 'nasabah.freezed.dart';

/// Jenis nasabah dari backend (`jenis_nasabah`). Nilai yang belum dikenal
/// menjadi [lainnya] agar aplikasi lama tetap berjalan.
enum JenisNasabah {
  siswa('Siswa'),
  guru('Guru'),
  karyawan('Karyawan'),
  lembaga('Lembaga'),
  lainnya('Nasabah');

  new(this.label);
  final String label;

  static JenisNasabah fromKode(Object? kode) =>
      values.firstWhere((j) => j.name == kode, orElse: () => JenisNasabah.lainnya);
}

/// Nasabah yang login (`Me` di API). Satu nasabah bisa memiliki banyak rekening.
@freezed
abstract class Nasabah with _$Nasabah {
  const factory({
    required String id,
    required String nama,
    required JenisNasabah jenis,

    /// NIS siswa, atau No. nasabah bila nasabah tidak punya NIS.
    required String nis,

    /// No. HP untuk login, selalu bentuk `08…`.
    required String noHp,
    @Default('') String namaPanggilan,
    @Default('SMK Negeri 2 Semarang') String sekolah,

    /// Kelas siswa ("X RPL 1"); `null` untuk jenis lain.
    String? kelas,
    @Default(<String>[]) List<String> nomorRekening,

    /// Login berhasil sebelum sesi ini (jam WIB).
    DateTime? loginTerakhir,
  }) = _Nasabah;

  const new _();

  bool get isSiswa => jenis == JenisNasabah.siswa;

  /// "NIS" hanya untuk siswa; jenis lain memakai No. nasabah.
  String get labelNis => isSiswa ? 'NIS' : 'No. nasabah';

  String get panggilan => namaPanggilan.isEmpty ? nama.split(' ').first : namaPanggilan;
}
