// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SavedAccount _$SavedAccountFromJson(Map<String, dynamic> json) => _SavedAccount(
  nomorInduk: json['nomor_induk'] as String,
  nama: json['nama'] as String,
  peran: $enumDecode(_$PeranEnumMap, json['peran']),
  kelas: json['kelas'] as String?,
  nomorRekening: json['nomor_rekening'] as String?,
);

Map<String, dynamic> _$SavedAccountToJson(_SavedAccount instance) => <String, dynamic>{
  'nomor_induk': instance.nomorInduk,
  'nama': instance.nama,
  'peran': _$PeranEnumMap[instance.peran]!,
  'kelas': instance.kelas,
  'nomor_rekening': instance.nomorRekening,
};

const _$PeranEnumMap = {Peran.siswa: 'siswa', Peran.guru: 'guru'};
