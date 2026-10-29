// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Perangkat _$PerangkatFromJson(Map<String, dynamic> json) => _Perangkat(
  id: json['id'] as String,
  nama: json['nama'] as String,
  jenis: $enumDecode(_$JenisPerangkatEnumMap, json['jenis']),
  lokasi: json['lokasi'] as String,
  terakhirAktif: DateTime.parse(json['terakhir_aktif'] as String),
  perangkatIni: json['perangkat_ini'] as bool? ?? false,
);

Map<String, dynamic> _$PerangkatToJson(_Perangkat instance) => <String, dynamic>{
  'id': instance.id,
  'nama': instance.nama,
  'jenis': _$JenisPerangkatEnumMap[instance.jenis]!,
  'lokasi': instance.lokasi,
  'terakhir_aktif': instance.terakhirAktif.toIso8601String(),
  'perangkat_ini': instance.perangkatIni,
};

const _$JenisPerangkatEnumMap = {JenisPerangkat.phone: 'phone', JenisPerangkat.tablet: 'tablet'};

_PilihanLimit _$PilihanLimitFromJson(Map<String, dynamic> json) => _PilihanLimit(
  nominal: (json['nominal'] as num).toInt(),
  label: json['label'] as String,
  butuhIzin: json['butuh_izin'] as bool? ?? false,
);

Map<String, dynamic> _$PilihanLimitToJson(_PilihanLimit instance) => <String, dynamic>{
  'nominal': instance.nominal,
  'label': instance.label,
  'butuh_izin': instance.butuhIzin,
};
