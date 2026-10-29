// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifikasi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Notifikasi _$NotifikasiFromJson(Map<String, dynamic> json) => _Notifikasi(
  id: json['id'] as String,
  kategori: $enumDecode(_$KategoriNotifikasiEnumMap, json['kategori']),
  jenis: $enumDecode(_$JenisNotifikasiEnumMap, json['jenis']),
  judul: json['judul'] as String,
  isi: json['isi'] as String,
  waktu: DateTime.parse(json['waktu'] as String),
  label: json['label'] as String? ?? '',
  dibaca: json['dibaca'] as bool? ?? false,
  aksi: json['aksi'] as String?,
);

Map<String, dynamic> _$NotifikasiToJson(_Notifikasi instance) => <String, dynamic>{
  'id': instance.id,
  'kategori': _$KategoriNotifikasiEnumMap[instance.kategori]!,
  'jenis': _$JenisNotifikasiEnumMap[instance.jenis]!,
  'judul': instance.judul,
  'isi': instance.isi,
  'waktu': instance.waktu.toIso8601String(),
  'label': instance.label,
  'dibaca': instance.dibaca,
  'aksi': instance.aksi,
};

const _$KategoriNotifikasiEnumMap = {
  KategoriNotifikasi.transaksi: 'transaksi',
  KategoriNotifikasi.info: 'info',
};

const _$JenisNotifikasiEnumMap = {
  JenisNotifikasi.setoran: 'setoran',
  JenisNotifikasi.qris: 'qris',
  JenisNotifikasi.transferMasuk: 'transfer_masuk',
  JenisNotifikasi.spp: 'spp',
  JenisNotifikasi.pengumuman: 'pengumuman',
  JenisNotifikasi.keamanan: 'keamanan',
  JenisNotifikasi.promo: 'promo',
};
