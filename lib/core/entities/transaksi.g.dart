// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaksi.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Transaksi _$TransaksiFromJson(Map<String, dynamic> json) => _Transaksi(
  id: json['id'] as String,
  rekeningId: json['rekening_id'] as String,
  judul: json['judul'] as String,
  waktu: DateTime.parse(json['waktu'] as String),
  nominal: (json['nominal'] as num).toInt(),
  arah: $enumDecode(_$ArahTransaksiEnumMap, json['arah']),
  kategori: $enumDecode(_$KategoriTransaksiEnumMap, json['kategori']),
  referensi: json['referensi'] as String,
  status: $enumDecodeNullable(_$StatusTransaksiEnumMap, json['status']) ?? StatusTransaksi.berhasil,
  keterangan: json['keterangan'] as String? ?? '',
  label: json['label'] as String? ?? '',
  metode: json['metode'] as String? ?? '',
  pihak: json['pihak'] as String?,
  biaya: (json['biaya'] as num?)?.toInt() ?? 0,
  catatan: json['catatan'] as String?,
  ikon: json['ikon'] as String?,
);

Map<String, dynamic> _$TransaksiToJson(_Transaksi instance) => <String, dynamic>{
  'id': instance.id,
  'rekening_id': instance.rekeningId,
  'judul': instance.judul,
  'waktu': instance.waktu.toIso8601String(),
  'nominal': instance.nominal,
  'arah': _$ArahTransaksiEnumMap[instance.arah]!,
  'kategori': _$KategoriTransaksiEnumMap[instance.kategori]!,
  'referensi': instance.referensi,
  'status': _$StatusTransaksiEnumMap[instance.status]!,
  'keterangan': instance.keterangan,
  'label': instance.label,
  'metode': instance.metode,
  'pihak': instance.pihak,
  'biaya': instance.biaya,
  'catatan': instance.catatan,
  'ikon': instance.ikon,
};

const _$ArahTransaksiEnumMap = {ArahTransaksi.masuk: 'masuk', ArahTransaksi.keluar: 'keluar'};

const _$KategoriTransaksiEnumMap = {
  KategoriTransaksi.qris: 'qris',
  KategoriTransaksi.transfer: 'transfer',
  KategoriTransaksi.kasir: 'kasir',
};

const _$StatusTransaksiEnumMap = {
  StatusTransaksi.berhasil: 'berhasil',
  StatusTransaksi.lunas: 'lunas',
  StatusTransaksi.terverifikasi: 'terverifikasi',
  StatusTransaksi.diproses: 'diproses',
  StatusTransaksi.gagal: 'gagal',
};
