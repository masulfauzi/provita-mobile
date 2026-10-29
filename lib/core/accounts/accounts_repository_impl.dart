import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';

class AccountsRepositoryImpl implements AccountsRepository {
  new(this.source);
  final AccountsSource source;

  @override
  Future<Result<List<Rekening>>> getRekening() => guardCall(source.getRekening);

  @override
  Future<Result<MutasiPage>> getMutasi(MutasiQuery query) => guardCall(() => source.getMutasi(query));

  @override
  Future<Result<RingkasanArusKas>> getRingkasan(String rekeningId, DateTime bulan) =>
      guardCall(() => source.getRingkasan(rekeningId, bulan));

  @override
  Future<Result<List<Transaksi>>> getTransaksiTerakhir({int limit = 4}) =>
      guardCall(() => source.getTransaksiTerakhir(limit));
}
