import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaksi.freezed.dart';

/// Arah uang; di API bernama `jenis`.
enum ArahTransaksi { masuk, keluar }

/// Kategori mutasi dari backend (`kategori`). Nilai baru yang belum dikenal
/// menjadi [lainnya] dan tidak dipakai sebagai filter.
enum KategoriTransaksi {
  setoranTunai('setoran_tunai', 'Setoran tunai'),
  penarikanTunai('penarikan_tunai', 'Penarikan tunai'),
  bunga('bunga', 'Bunga'),
  biayaAdmin('biaya_admin', 'Biaya administrasi'),
  pindahBuku('pindah_buku', 'Pindah buku'),
  penutupan('penutupan', 'Penutupan rekening'),
  koreksi('koreksi', 'Koreksi'),
  lainnya('', 'Lainnya');

  new(this.kode, this.label);

  /// Nilai di API.
  final String kode;
  final String label;

  static KategoriTransaksi fromKode(Object? kode) =>
      values.firstWhere((k) => k.kode == kode, orElse: () => KategoriTransaksi.lainnya);

  /// Kategori yang boleh dikirim sebagai filter.
  static List<KategoriTransaksi> get filter => values.where((k) => k != lainnya).toList();
}

@freezed
abstract class Transaksi with _$Transaksi {
  const factory({
    /// Kunci unik. Jangan memakai [referensi]: nomor bukti bisa sama.
    required String id,
    required String rekeningId,

    /// Jam WIB, apa pun zona waktu perangkat.
    required DateTime waktu,

    /// Nominal positif dalam **sen**; arah ditentukan [arah].
    required int nominalSen,
    required ArahTransaksi arah,
    required KategoriTransaksi kategori,
    required String referensi,
    @Default('') String keterangan,
    int? saldoSetelahSen,

    /// Nama petugas; "Sistem" untuk transaksi otomatis.
    String? petugas,
  }) = _Transaksi;

  const new _();

  bool get masuk => arah == ArahTransaksi.masuk;

  /// Judul baris: keterangan dari server, atau nama kategori bila kosong.
  String get judul => keterangan.isEmpty ? kategori.label : keterangan;
}
