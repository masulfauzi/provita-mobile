import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifikasi.freezed.dart';
part 'notifikasi.g.dart';

enum KategoriNotifikasi { transaksi, info }

@JsonEnum(fieldRename: FieldRename.snake)
enum JenisNotifikasi { setoran, qris, transferMasuk, spp, pengumuman, keamanan, promo }

@freezed
abstract class Notifikasi with _$Notifikasi {
  const factory Notifikasi({
    required String id,
    required KategoriNotifikasi kategori,
    required JenisNotifikasi jenis,
    required String judul,
    required String isi,
    required DateTime waktu,

    /// Label kecil, mis. "QRIS Kantin".
    @Default('') String label,
    @Default(false) bool dibaca,

    /// Teks tautan aksi, mis. "Lihat Jadwal Lengkap".
    String? aksi,
  }) = _Notifikasi;

  factory Notifikasi.fromJson(Map<String, dynamic> json) => _$NotifikasiFromJson(json);
}
