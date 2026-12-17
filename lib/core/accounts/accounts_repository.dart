import 'dart:typed_data';

import 'package:bank_provita/core/accounts/periode.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/result/result.dart';

export 'package:bank_provita/core/accounts/periode.dart';

/// Filter mutasi rekening. Mutasi selalu per rekening; penyaringan dan
/// pencarian dikerjakan server.
class MutasiQuery {
  const new({
    required this.rekeningId,
    required this.periode,
    this.arah,
    this.kategori,
    this.cari = '',
    this.page = 1,
    this.perPage = 25,
  });

  final String rekeningId;
  final Periode periode;
  final ArahTransaksi? arah;
  final KategoriTransaksi? kategori;
  final String cari;
  final int page;
  final int perPage;

  MutasiQuery copyWith({int? page}) => MutasiQuery(
    rekeningId: rekeningId,
    periode: periode,
    arah: arah,
    kategori: kategori,
    cari: cari,
    page: page ?? this.page,
    perPage: perPage,
  );
}

class MutasiPage {
  const new({
    required this.items,
    required this.page,
    required this.hasMore,
    required this.total,
    required this.ringkasan,
  });

  final List<Transaksi> items;
  final int page;
  final bool hasMore;
  final int total;

  /// Ringkasan seluruh periode; tidak terpengaruh filter maupun halaman.
  final RingkasanMutasi ringkasan;
}

/// Ringkasan periode, semua dalam sen.
class RingkasanMutasi {
  const new({
    required this.saldoAwalSen,
    required this.totalMasukSen,
    required this.totalKeluarSen,
    required this.saldoAkhirSen,
    this.jumlahMasuk = 0,
    this.jumlahKeluar = 0,
  });

  final int saldoAwalSen;
  final int totalMasukSen;
  final int totalKeluarSen;
  final int saldoAkhirSen;
  final int jumlahMasuk;
  final int jumlahKeluar;
}

/// File PDF rekening koran yang sudah dipastikan berisi PDF.
class RekeningKoran {
  const new({required this.namaFile, required this.bytes});
  final String namaFile;
  final Uint8List bytes;
}

/// Kontrak data rekening & mutasi (dipakai beranda, riwayat, QRIS, profil).
abstract interface class AccountsRepository {
  /// Semua rekening, termasuk yang sudah ditutup.
  Future<Result<List<Rekening>>> getRekening();
  Future<Result<MutasiPage>> getMutasi(MutasiQuery query);

  /// Transaksi terbaru dari semua rekening (beranda).
  Future<Result<List<Transaksi>>> getTransaksiTerakhir({int limit = 5});

  Future<Result<RekeningKoran>> unduhRekeningKoran(Rekening rekening, Periode periode);
}
