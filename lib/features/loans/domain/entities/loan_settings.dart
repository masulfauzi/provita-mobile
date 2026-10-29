import 'package:freezed_annotation/freezed_annotation.dart';

part 'loan_settings.freezed.dart';
part 'loan_settings.g.dart';

@freezed
abstract class TujuanPinjaman with _$TujuanPinjaman {
  const factory TujuanPinjaman({required String id, required String label, required String ikon}) =
      _TujuanPinjaman;
  factory TujuanPinjaman.fromJson(Map<String, dynamic> json) => _$TujuanPinjamanFromJson(json);
}

@freezed
abstract class KontakBankMini with _$KontakBankMini {
  const factory KontakBankMini({
    required String nama,
    required String jam,
    required String whatsapp,
    required String lokasi,
  }) = _KontakBankMini;
  factory KontakBankMini.fromJson(Map<String, dynamic> json) => _$KontakBankMiniFromJson(json);
}

/// Pengaturan pinjaman, selaras dengan aturan pinjaman backend
/// (angsuran pokok + jasa flat per bulan).
@freezed
abstract class LoanSettings with _$LoanSettings {
  const factory LoanSettings({
    required int plafonMin,
    required int plafonMax,
    required int plafonStep,
    required int plafonDefault,
    required List<int> tenorBulan,
    required int tenorDefault,
    required double jasaPersenPerTahun,
    required List<TujuanPinjaman> tujuan,
    required KontakBankMini kontak,
    @Default(0) int biayaAdmin,
  }) = _LoanSettings;
  factory LoanSettings.fromJson(Map<String, dynamic> json) => _$LoanSettingsFromJson(json);
}
