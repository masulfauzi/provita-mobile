import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/result/result.dart';

/// Filter mutasi rekening. Mutasi selalu per rekening.
class MutasiQuery {
  const new({
    required this.rekeningId,
    required this.bulan,
    this.arah,
    this.kategori,
    this.cari = '',
    this.page = 1,
    this.perPage = 10,
  });

  final String rekeningId;

  /// Bulan yang ditampilkan (hari diabaikan).
  final DateTime bulan;
  final ArahTransaksi? arah;
  final KategoriTransaksi? kategori;
  final String cari;
  final int page;
  final int perPage;

  DateTime get from => DateTime(bulan.year, bulan.month);
  DateTime get to => DateTime(bulan.year, bulan.month + 1);

  MutasiQuery copyWith({int? page}) => MutasiQuery(
    rekeningId: rekeningId,
    bulan: bulan,
    arah: arah,
    kategori: kategori,
    cari: cari,
    page: page ?? this.page,
    perPage: perPage,
  );
}

class MutasiPage {
  const new({required this.items, required this.page, required this.hasMore});
  final List<Transaksi> items;
  final int page;
  final bool hasMore;
}

class RingkasanArusKas {
  const new({required this.pemasukan, required this.pengeluaran});
  final int pemasukan;
  final int pengeluaran;
}

/// Kontrak data rekening & mutasi (dipakai beranda, riwayat, QRIS, profil).
abstract interface class AccountsRepository {
  Future<Result<List<Rekening>>> getRekening();
  Future<Result<MutasiPage>> getMutasi(MutasiQuery query);
  Future<Result<RingkasanArusKas>> getRingkasan(String rekeningId, DateTime bulan);

  /// Transaksi terbaru dari semua rekening (beranda).
  Future<Result<List<Transaksi>>> getTransaksiTerakhir({int limit = 4});
}
