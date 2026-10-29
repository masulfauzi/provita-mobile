// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rekening.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Rekening _$RekeningFromJson(Map<String, dynamic> json) => _Rekening(
  id: json['id'] as String,
  nomor: json['nomor'] as String,
  nama: json['nama'] as String,
  jenis: $enumDecode(_$JenisRekeningEnumMap, json['jenis']),
  saldo: (json['saldo'] as num).toInt(),
  label: json['label'] as String?,
  keterangan: json['keterangan'] as String?,
  aktif: json['aktif'] as bool? ?? true,
  utama: json['utama'] as bool? ?? false,
);

Map<String, dynamic> _$RekeningToJson(_Rekening instance) => <String, dynamic>{
  'id': instance.id,
  'nomor': instance.nomor,
  'nama': instance.nama,
  'jenis': _$JenisRekeningEnumMap[instance.jenis]!,
  'saldo': instance.saldo,
  'label': instance.label,
  'keterangan': instance.keterangan,
  'aktif': instance.aktif,
  'utama': instance.utama,
};

const _$JenisRekeningEnumMap = {
  JenisRekening.reguler: 'reguler',
  JenisRekening.berjangka: 'berjangka',
  JenisRekening.deposito: 'deposito',
};
