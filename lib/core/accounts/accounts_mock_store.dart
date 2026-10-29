import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:intl/intl.dart';

/// State rekening & transaksi in-memory di [MockServer], dibagi oleh mock
/// source rekening dan fitur yang mengubah saldo (QRIS).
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
      (userId, list) =>
          MapEntry(userId, (list as List).map((e) => Rekening.fromJson(e as Map<String, dynamic>)).toList()),
    );
    server.setState(_rekeningKey, data);
    return data;
  }

  Future<List<Rekening>> rekening(String userId) async => (await _allRekening())[userId] ?? [];

  Future<List<Transaksi>> semuaTransaksi() async {
    final existing = server.state<List<Transaksi>?>(_transaksiKey, () => null);
    if (existing != null) return existing;
    final now = server.now();
    final today = DateTime(now.year, now.month, now.day);
    final list = (await server.loadList('transactions/mutasi.json')).map((e) {
      final parts = (e['jam'] as String).split(':').map(int.parse).toList();
      final waktu = today
          .subtract(Duration(days: e['hari_lalu'] as int))
          .add(Duration(hours: parts[0], minutes: parts[1], seconds: parts.length > 2 ? parts[2] : 0));
      return Transaksi.fromJson({
        ...e,
        'waktu': waktu.toIso8601String(),
        'referensi': e['referensi'] ?? _referensi(e['kategori'] as String, waktu, e['id'] as String),
      });
    }).toList()..sort((a, b) => b.waktu.compareTo(a.waktu));
    server.setState(_transaksiKey, list);
    return list;
  }

  static String _referensi(String kategori, DateTime waktu, String id) {
    final kode = switch (kategori) {
      'qris' => 'QRS',
      'transfer' => 'TRF',
      _ => 'KSR',
    };
    final digits = id.replaceAll(RegExp(r'\D'), '').padLeft(4, '0');
    return 'TRX-$kode-${DateFormat('yyyyMMdd').format(waktu)}-$digits';
  }

  /// Mendebet saldo dan mencatat transaksi keluar.
  Future<Transaksi> debit({
    required String userId,
    required String rekeningId,
    required Transaksi transaksi,
  }) async {
    final all = await _allRekening();
    final list = all[userId] ?? [];
    final index = list.indexWhere((r) => r.id == rekeningId);
    if (index < 0) throw const Failure(FailureType.notFound, 'Rekening tidak ditemukan.');
    final rek = list[index];
    if (!rek.bisaBayar) {
      throw const Failure(FailureType.validation, 'Rekening ini tidak dapat dipakai bertransaksi.');
    }
    if (rek.saldo < transaksi.nominal + transaksi.biaya) throw const Failure.insufficientBalance();
    list[index] = rek.copyWith(saldo: rek.saldo - transaksi.nominal - transaksi.biaya);
    (await semuaTransaksi()).insert(0, transaksi);
    return transaksi;
  }
}
