// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loan_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TujuanPinjaman _$TujuanPinjamanFromJson(Map<String, dynamic> json) =>
    _TujuanPinjaman(id: json['id'] as String, label: json['label'] as String, ikon: json['ikon'] as String);

Map<String, dynamic> _$TujuanPinjamanToJson(_TujuanPinjaman instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'ikon': instance.ikon,
};

_KontakBankMini _$KontakBankMiniFromJson(Map<String, dynamic> json) => _KontakBankMini(
  nama: json['nama'] as String,
  jam: json['jam'] as String,
  whatsapp: json['whatsapp'] as String,
  lokasi: json['lokasi'] as String,
);

Map<String, dynamic> _$KontakBankMiniToJson(_KontakBankMini instance) => <String, dynamic>{
  'nama': instance.nama,
  'jam': instance.jam,
  'whatsapp': instance.whatsapp,
  'lokasi': instance.lokasi,
};

_LoanSettings _$LoanSettingsFromJson(Map<String, dynamic> json) => _LoanSettings(
  plafonMin: (json['plafon_min'] as num).toInt(),
  plafonMax: (json['plafon_max'] as num).toInt(),
  plafonStep: (json['plafon_step'] as num).toInt(),
  plafonDefault: (json['plafon_default'] as num).toInt(),
  tenorBulan: (json['tenor_bulan'] as List<dynamic>).map((e) => (e as num).toInt()).toList(),
  tenorDefault: (json['tenor_default'] as num).toInt(),
  jasaPersenPerTahun: (json['jasa_persen_per_tahun'] as num).toDouble(),
  tujuan: (json['tujuan'] as List<dynamic>)
      .map((e) => TujuanPinjaman.fromJson(e as Map<String, dynamic>))
      .toList(),
  kontak: KontakBankMini.fromJson(json['kontak'] as Map<String, dynamic>),
  biayaAdmin: (json['biaya_admin'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$LoanSettingsToJson(_LoanSettings instance) => <String, dynamic>{
  'plafon_min': instance.plafonMin,
  'plafon_max': instance.plafonMax,
  'plafon_step': instance.plafonStep,
  'plafon_default': instance.plafonDefault,
  'tenor_bulan': instance.tenorBulan,
  'tenor_default': instance.tenorDefault,
  'jasa_persen_per_tahun': instance.jasaPersenPerTahun,
  'tujuan': instance.tujuan.map((e) => e.toJson()).toList(),
  'kontak': instance.kontak.toJson(),
  'biaya_admin': instance.biayaAdmin,
};
