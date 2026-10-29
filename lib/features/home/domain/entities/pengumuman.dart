import 'package:freezed_annotation/freezed_annotation.dart';

part 'pengumuman.freezed.dart';
part 'pengumuman.g.dart';

/// Pengumuman sekolah / Bank Mini di beranda.
@freezed
abstract class Pengumuman with _$Pengumuman {
  const factory Pengumuman({
    required String id,
    required String judul,
    required String isi,

    /// Bagian [isi] yang dicetak tebal.
    String? tebal,
  }) = _Pengumuman;

  factory Pengumuman.fromJson(Map<String, dynamic> json) => _$PengumumanFromJson(json);
}
