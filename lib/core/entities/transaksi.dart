import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaksi.freezed.dart';
part 'transaksi.g.dart';

enum ArahTransaksi { masuk, keluar }

enum KategoriTransaksi {
  qris('QRIS Kantin'),
  transfer('Transfer'),
  kasir('SPP & Kasir');

  new(this.label);
  final String label;
}

enum StatusTransaksi {
  berhasil('Berhasil'),
  lunas('Lunas'),
  terverifikasi('Terverifikasi'),
  diproses('Diproses'),
  gagal('Gagal');

  new(this.label);
  final String label;
}

@freezed
abstract class Transaksi with _$Transaksi {
  const factory({
    required String id,
    required String rekeningId,
    required String judul,
    required DateTime waktu,

    /// Nominal positif dalam rupiah; arah ditentukan [arah].
    required int nominal,
    required ArahTransaksi arah,
    required KategoriTransaksi kategori,
    required String referensi,
    @Default(StatusTransaksi.berhasil) StatusTransaksi status,
    @Default('') String keterangan,

    /// Label badge di daftar, mis. "QRIS", "Transfer", "Kasir SMKN 2".
    @Default('') String label,
    @Default('') String metode,

    /// Merchant / penerima / pengirim.
    String? pihak,
    @Default(0) int biaya,
    String? catatan,

    /// Nama ikon Material Symbols (opsional) untuk tampilan khusus.
    String? ikon,
  }) = _Transaksi;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$TransaksiFromJson(json);

  bool get masuk => arah == ArahTransaksi.masuk;
}
