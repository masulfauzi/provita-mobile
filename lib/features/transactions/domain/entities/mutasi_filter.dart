import 'package:bank_provita/core/accounts/periode.dart';
import 'package:bank_provita/core/entities/transaksi.dart';

/// Filter layar mutasi. Data diambil lewat `core/accounts` (dibagi
/// dengan beranda), sehingga fitur ini tidak punya lapisan data sendiri.
class MutasiFilter {
  const MutasiFilter({required this.periode, this.arah, this.kategori, this.cari = ''});

  final Periode periode;
  final ArahTransaksi? arah;
  final KategoriTransaksi? kategori;
  final String cari;

  /// Tanpa filter selain periode.
  bool get isDefault => arah == null && kategori == null && cari.isEmpty;

  /// Filter dengan periode yang sama menghasilkan ringkasan yang sama.
  MutasiFilter copyWith({
    Periode? periode,
    ArahTransaksi? Function()? arah,
    KategoriTransaksi? Function()? kategori,
    String? cari,
  }) => MutasiFilter(
    periode: periode ?? this.periode,
    arah: arah == null ? this.arah : arah(),
    kategori: kategori == null ? this.kategori : kategori(),
    cari: cari ?? this.cari,
  );
}
