// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pengumuman.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pengumuman _$PengumumanFromJson(Map<String, dynamic> json) => _Pengumuman(
  id: json['id'] as String,
  judul: json['judul'] as String,
  isi: json['isi'] as String,
  tebal: json['tebal'] as String?,
);

Map<String, dynamic> _$PengumumanToJson(_Pengumuman instance) => <String, dynamic>{
  'id': instance.id,
  'judul': instance.judul,
  'isi': instance.isi,
  'tebal': instance.tebal,
};
