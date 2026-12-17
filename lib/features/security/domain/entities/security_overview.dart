import 'package:freezed_annotation/freezed_annotation.dart';

part 'security_overview.freezed.dart';
part 'security_overview.g.dart';

enum JenisPerangkat { phone, tablet }

@freezed
abstract class Perangkat with _$Perangkat {
  const factory Perangkat({
    required String id,
    required String nama,
    required JenisPerangkat jenis,
    required String lokasi,
    required DateTime terakhirAktif,
    @Default(false) bool perangkatIni,
  }) = _Perangkat;

  factory Perangkat.fromJson(Map<String, dynamic> json) => _$PerangkatFromJson(json);
}

@freezed
abstract class PilihanLimit with _$PilihanLimit {
  const factory PilihanLimit({required int nominal, required String label, @Default(false) bool butuhIzin}) =
      _PilihanLimit;

  factory PilihanLimit.fromJson(Map<String, dynamic> json) => _$PilihanLimitFromJson(json);
}

/// Ringkasan keamanan akun.
@freezed
abstract class SecurityOverview with _$SecurityOverview {
  const factory SecurityOverview({
    required int limitHarian,
    required int terpakaiHariIni,
    required List<PilihanLimit> pilihanLimit,
    required List<Perangkat> perangkat,
    required int pinTerakhirDiubahHari,
    required int biometrikMaksTanpaPin,
  }) = _SecurityOverview;

  const SecurityOverview._();

  int get sisaKuota => (limitHarian - terpakaiHariIni).clamp(0, limitHarian);
}
