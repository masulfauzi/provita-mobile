import 'package:bank_provita/core/entities/transaksi.dart';

/// Filter layar riwayat. Data diambil lewat `core/accounts` (dibagi
/// dengan beranda), sehingga fitur ini tidak punya lapisan data sendiri.
class MutasiFilter {
  const MutasiFilter({required this.bulan, this.arah, this.kategori, this.cari = ''});

  final DateTime bulan;
  final ArahTransaksi? arah;
  final KategoriTransaksi? kategori;
  final String cari;

  bool get isDefault => arah == null && kategori == null && cari.isEmpty;

  MutasiFilter copyWith({
    DateTime? bulan,
    ArahTransaksi? arah,
    bool clearArah = false,
    KategoriTransaksi? kategori,
    bool clearKategori = false,
    String? cari,
  }) => MutasiFilter(
    bulan: bulan ?? this.bulan,
    arah: clearArah ? null : arah ?? this.arah,
    kategori: clearKategori ? null : kategori ?? this.kategori,
    cari: cari ?? this.cari,
  );
}
