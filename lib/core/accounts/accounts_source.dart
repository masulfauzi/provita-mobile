import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';

/// Sumber data rekening; diimplementasikan oleh mock dan remote.
abstract interface class AccountsSource {
  Future<List<Rekening>> getRekening();
  Future<MutasiPage> getMutasi(MutasiQuery query);
  Future<RingkasanArusKas> getRingkasan(String rekeningId, DateTime bulan);
  Future<List<Transaksi>> getTransaksiTerakhir(int limit);
}
