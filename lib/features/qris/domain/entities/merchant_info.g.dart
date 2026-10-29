// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merchant_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MerchantInfo _$MerchantInfoFromJson(Map<String, dynamic> json) => _MerchantInfo(
  nmid: json['nmid'] as String,
  nama: json['nama'] as String,
  lokasi: json['lokasi'] as String? ?? 'SMK Negeri 2 Semarang',
  kategori: json['kategori'] as String? ?? 'Merchant',
  resmi: json['resmi'] as bool? ?? false,
);

Map<String, dynamic> _$MerchantInfoToJson(_MerchantInfo instance) => <String, dynamic>{
  'nmid': instance.nmid,
  'nama': instance.nama,
  'lokasi': instance.lokasi,
  'kategori': instance.kategori,
  'resmi': instance.resmi,
};
