import 'package:freezed_annotation/freezed_annotation.dart';

part 'rekening.freezed.dart';
part 'rekening.g.dart';

/// Jenis produk simpanan, selaras dengan model backend.
enum JenisRekening {
  reguler('Tabungan Reguler'),
  berjangka('Tabungan Berjangka'),
  deposito('Deposito');

  new(this.label);
  final String label;
}

@freezed
abstract class Rekening with _$Rekening {
  const factory({
    required String id,
    required String nomor,
    required String nama,
    required JenisRekening jenis,

    /// Saldo dalam rupiah (int, tidak pernah double).
    required int saldo,

    /// Label kecil di kartu, mis. "SPP & Ujian".
    String? label,

    /// Keterangan status saldo, mis. "SPP Nov Tersedia".
    String? keterangan,
    @Default(true) bool aktif,
    @Default(false) bool utama,
  }) = _Rekening;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$RekeningFromJson(json);

  /// Deposito & tabungan berjangka tidak boleh dipakai bayar/transfer.
  bool get bisaBayar => aktif && jenis == JenisRekening.reguler;

  String get labelSaldo => bisaBayar ? 'Saldo Tersedia' : 'Saldo Terkunci Aman';
}
