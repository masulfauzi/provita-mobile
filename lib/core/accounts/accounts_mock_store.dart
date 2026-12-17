import 'package:bank_provita/core/dto/rekening_dto.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/utils/formatters.dart';

/// State rekening & transaksi in-memory di [MockServer], dibagi oleh mock
/// source rekening dan simulasi yang mengubah saldo (QRIS).
class AccountsMockStore {
  new(this.server);
  final MockServer server;

  static const _rekeningKey = 'accounts.rekening';
  static const _transaksiKey = 'accounts.transaksi';

  Future<Map<String, List<Rekening>>> _allRekening() async {
    final existing = server.state<Map<String, List<Rekening>>?>(_rekeningKey, () => null);
    if (existing != null) return existing;
    final json = await server.loadMap('accounts/rekening.json');
    final data = json.map(
      (userId, list) => MapEntry(userId, [
        for (final r in (list as List).cast<Map<String, dynamic>>()) rekeningFromJson(r),
      ]),
    );
    server.setState(_rekeningKey, data);
    return data;
  }

  Future<List<Rekening>> rekening(String userId) async => (await _allRekening())[userId] ?? [];

  /// Semua transaksi, terbaru dulu. Tanggal di file relatif terhadap hari ini
  /// (`hari_lalu`, `jam`), dan `saldo_setelah` dihitung mundur dari saldo rekening.
  Future<List<Transaksi>> semuaTransaksi() async {
    final existing = server.state<List<Transaksi>?>(_transaksiKey, () => null);
    if (existing != null) return existing;
    final saldo = {
      for (final list in (await _allRekening()).values)
        for (final r in list) r.id: r.saldoSen,
    };
    final rows = (await server.loadList('transactions/mutasi.json')).map((e) {
      final [h, m, s] = (e['jam'] as String).split(':').map(int.parse).toList();
      final hari = sekarang;
      final waktu = DateTime(hari.year, hari.month, hari.day - (e['hari_lalu'] as int), h, m, s);
      return (waktu: waktu, json: e);
    }).toList()..sort((a, b) => b.waktu.compareTo(a.waktu));
    final list = <Transaksi>[];
    for (final (:waktu, :json) in rows) {
      final t = transaksiFromJson({
        ...json,
        'waktu': '${waktu.toIso8601String()}+07:00',
        'no_referensi': (json['id'] as String).toUpperCase().padLeft(8, '0'),
      });
      final setelah = saldo[t.rekeningId] ?? 0;
      list.add(t.copyWith(saldoSetelahSen: setelah));
      saldo[t.rekeningId] = setelah - (t.masuk ? t.nominalSen : -t.nominalSen);
    }
    server.setState(_transaksiKey, list);
    return list;
  }

  /// Jam server tiruan menurut WIB.
  DateTime get sekarang => waktuWib(server.now().toUtc().toIso8601String());

  /// Mendebet saldo dan mencatat transaksi keluar (simulasi QRIS).
  Future<Transaksi> debit({
    required String userId,
    required String rekeningId,
    required Transaksi transaksi,
  }) async {
    final list = (await _allRekening())[userId] ?? [];
    final index = list.indexWhere((r) => r.id == rekeningId);
    if (index < 0) throw const Failure(FailureType.notFound, 'Rekening tidak ditemukan.');
    final rek = list[index];
    if (!rek.bisaBayar) {
      throw const Failure(FailureType.validation, 'Rekening ini tidak dapat dipakai bertransaksi.');
    }
    if (rek.saldoSen < transaksi.nominalSen) throw const Failure.insufficientBalance();
    final mutasi = await semuaTransaksi();
    final sisa = rek.saldoSen - transaksi.nominalSen;
    list[index] = rek.copyWith(saldoSen: sisa);
    final tercatat = transaksi.copyWith(saldoSetelahSen: sisa);
    mutasi.insert(0, tercatat);
    return tercatat;
  }
}
