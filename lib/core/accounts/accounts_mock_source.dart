import 'package:bank_provita/core/accounts/accounts_mock_store.dart';
import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';

/// Rekening & mutasi dari `assets/mock/accounts` dan `assets/mock/transactions`.
class AccountsMockSource implements AccountsSource {
  new(this.server, {required this.currentUserId}) : store = AccountsMockStore(server);

  final MockServer server;
  final AccountsMockStore store;
  final String? Function() currentUserId;

  String get _userId => currentUserId() ?? (throw const Failure.unauthorized());

  Future<Set<String>> _rekeningIds() async => (await store.rekening(_userId)).map((r) => r.id).toSet();

  @override
  Future<List<Rekening>> getRekening() => server.request(() => store.rekening(_userId));

  @override
  Future<MutasiPage> getMutasi(MutasiQuery q) => server.request(() async {
    if (server.isEmptyScenario) return const MutasiPage(items: [], page: 1, hasMore: false);
    final keyword = q.cari.trim().toLowerCase();
    final filtered = (await store.semuaTransaksi()).where((t) {
      if (t.rekeningId != q.rekeningId) return false;
      if (t.waktu.isBefore(q.from) || !t.waktu.isBefore(q.to)) return false;
      if (q.arah != null && t.arah != q.arah) return false;
      if (q.kategori != null && t.kategori != q.kategori) return false;
      if (keyword.isNotEmpty) {
        final haystack = '${t.judul} ${t.keterangan} ${t.pihak ?? ''} ${t.referensi}'.toLowerCase();
        if (!haystack.contains(keyword)) return false;
      }
      return true;
    }).toList();
    final start = (q.page - 1) * q.perPage;
    final items = filtered.skip(start).take(q.perPage).toList();
    return MutasiPage(items: items, page: q.page, hasMore: start + items.length < filtered.length);
  });

  @override
  Future<RingkasanArusKas> getRingkasan(String rekeningId, DateTime bulan) => server.request(() async {
    if (server.isEmptyScenario) return const RingkasanArusKas(pemasukan: 0, pengeluaran: 0);
    final from = DateTime(bulan.year, bulan.month);
    final to = DateTime(bulan.year, bulan.month + 1);
    var masuk = 0;
    var keluar = 0;
    for (final t in await store.semuaTransaksi()) {
      if (t.rekeningId != rekeningId || t.waktu.isBefore(from) || !t.waktu.isBefore(to)) {
        continue;
      }
      if (t.arah == ArahTransaksi.masuk) {
        masuk += t.nominal;
      } else {
        keluar += t.nominal;
      }
    }
    return RingkasanArusKas(pemasukan: masuk, pengeluaran: keluar);
  });

  @override
  Future<List<Transaksi>> getTransaksiTerakhir(int limit) => server.request(() async {
    if (server.isEmptyScenario) return <Transaksi>[];
    final ids = await _rekeningIds();
    return (await store.semuaTransaksi()).where((t) => ids.contains(t.rekeningId)).take(limit).toList();
  });
}
