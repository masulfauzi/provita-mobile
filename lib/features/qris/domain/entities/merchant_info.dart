import 'package:freezed_annotation/freezed_annotation.dart';

part 'merchant_info.freezed.dart';
part 'merchant_info.g.dart';

/// Data merchant terdaftar di Bank Provita.
@freezed
abstract class MerchantInfo with _$MerchantInfo {
  const factory MerchantInfo({
    required String nmid,
    required String nama,
    @Default('SMK Negeri 2 Semarang') String lokasi,
    @Default('Merchant') String kategori,
    @Default(false) bool resmi,
  }) = _MerchantInfo;

  factory MerchantInfo.fromJson(Map<String, dynamic> json) => _$MerchantInfoFromJson(json);
}
