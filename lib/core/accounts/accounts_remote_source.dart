import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:intl/intl.dart';

/// Rekening & mutasi dari API Laravel `/api/v1` (lihat docs/api-contract.md).
class AccountsRemoteSource implements AccountsSource {
  new(this.dio);
  final Dio dio;

  static final _date = DateFormat('yyyy-MM-dd');

  List<Map<String, dynamic>> _list(Response<dynamic> r) =>
      unwrapData<List<dynamic>>(r).cast<Map<String, dynamic>>();

  @override
  Future<List<Rekening>> getRekening() async {
    final res = await dio.get<dynamic>('/rekening');
    return _list(res).map(Rekening.fromJson).toList();
  }

  @override
  Future<MutasiPage> getMutasi(MutasiQuery q) async {
    final res = await dio.get<dynamic>(
      '/rekening/${q.rekeningId}/mutasi',
      queryParameters: {
        'from': _date.format(q.from),
        'to': _date.format(q.to.subtract(const Duration(days: 1))),
        if (q.arah != null) 'jenis': q.arah!.name,
        if (q.kategori != null) 'kategori': q.kategori!.name,
        if (q.cari.isNotEmpty) 'q': q.cari,
        'page': q.page,
        'per_page': q.perPage,
      },
    );
    final body = res.data as Map<String, dynamic>;
    final meta = body['meta'] as Map<String, dynamic>? ?? const {};
    final current = meta['current_page'] as int? ?? q.page;
    final last = meta['last_page'] as int? ?? current;
    return MutasiPage(
      items: _list(res).map(Transaksi.fromJson).toList(),
      page: current,
      hasMore: current < last,
    );
  }

  @override
  Future<RingkasanArusKas> getRingkasan(String rekeningId, DateTime bulan) async {
    final from = DateTime(bulan.year, bulan.month);
    final to = DateTime(bulan.year, bulan.month + 1).subtract(const Duration(days: 1));
    final res = await dio.get<dynamic>(
      '/rekening/$rekeningId/mutasi/ringkasan',
      queryParameters: {'from': _date.format(from), 'to': _date.format(to)},
    );
    final data = unwrapData<Map<String, dynamic>>(res);
    return RingkasanArusKas(
      pemasukan: data['pemasukan'] as int? ?? 0,
      pengeluaran: data['pengeluaran'] as int? ?? 0,
    );
  }

  @override
  Future<List<Transaksi>> getTransaksiTerakhir(int limit) async {
    final res = await dio.get<dynamic>('/mutasi/terakhir', queryParameters: {'limit': limit});
    return _list(res).map(Transaksi.fromJson).toList();
  }
}
