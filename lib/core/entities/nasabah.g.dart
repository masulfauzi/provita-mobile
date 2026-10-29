// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nasabah.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Nasabah _$NasabahFromJson(Map<String, dynamic> json) => _Nasabah(
  id: json['id'] as String,
  nama: json['nama'] as String,
  peran: $enumDecode(_$PeranEnumMap, json['peran']),
  nomorNasabah: json['nomor_nasabah'] as String,
  nomorInduk: json['nomor_induk'] as String,
  sekolah: json['sekolah'] as String? ?? 'SMK Negeri 2 Semarang',
  kelas: json['kelas'] as String?,
  tanggalLahir: json['tanggal_lahir'] == null ? null : DateTime.parse(json['tanggal_lahir'] as String),
  telepon: json['telepon'] as String?,
);

Map<String, dynamic> _$NasabahToJson(_Nasabah instance) => <String, dynamic>{
  'id': instance.id,
  'nama': instance.nama,
  'peran': _$PeranEnumMap[instance.peran]!,
  'nomor_nasabah': instance.nomorNasabah,
  'nomor_induk': instance.nomorInduk,
  'sekolah': instance.sekolah,
  'kelas': instance.kelas,
  'tanggal_lahir': instance.tanggalLahir?.toIso8601String(),
  'telepon': instance.telepon,
};

const _$PeranEnumMap = {Peran.siswa: 'siswa', Peran.guru: 'guru'};
