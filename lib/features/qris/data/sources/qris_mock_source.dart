import 'package:bank_provita/core/accounts/accounts_mock_store.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_pin_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/features/qris/data/sources/qris_source.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';
import 'package:bank_provita/features/qris/domain/qris_parser.dart';
import 'package:intl/intl.dart';

/// Simulasi QRIS: merchant dari `assets/mock/qris/merchants.json`, saldo
/// didebet di state mock rekening, skenario gagal mengikuti dev panel.
class QrisMockSource implements QrisSource {
  QrisMockSource(this.server, {required this.currentUserId})
    : accounts = AccountsMockStore(server),
      pins = MockPinStore(server);

  final MockServer server;
  final AccountsMockStore accounts;
  final MockPinStore pins;
  final String? Function() currentUserId;

  Future<List<MerchantInfo>> _merchants() async =>
      (await server.loadList('qris/merchants.json')).map(MerchantInfo.fromJson).toList();

  @override
  Future<MerchantInfo> resolveMerchant(QrisPayload payload) => server.request(() async {
    if (server.scenario == MockScenario.qrInvalid) throw const Failure.invalidQr();
    final match = (await _merchants()).where((m) => m.nmid == payload.nmid).firstOrNull;
    if (match == null) throw const Failure.invalidQr();
    return match;
  });

  @override
  Future<String> resolveManualCode(String code) => server.request(() async {
    final input = code.trim();
    if (QrisParser.isValid(input)) return input;
    final normalized = input.toUpperCase();
    final match = (await _merchants())
        .where((m) => m.nmid == normalized || m.nmid.endsWith(normalized))
        .firstOrNull;
    if (match == null || normalized.length < 4) throw const Failure.invalidQr();
    return QrisParser.encode(merchantName: match.nama, nmid: match.nmid);
  });

  @override
  Future<QrisReceipt> pay(QrisPaymentRequest r) => server.request(() async {
    final userId = currentUserId() ?? (throw const Failure.unauthorized());
    if (server.scenario == MockScenario.saldoKurang) throw const Failure.insufficientBalance();
    if (r.biometric) {
      if (r.nominal > await biometricLimit()) {
        throw const Failure(FailureType.validation, 'Nominal di atas batas biometrik. Gunakan PIN.');
      }
    } else if (r.pin == null || !await pins.verify(userId, r.pin!)) {
      throw const Failure.wrongPin();
    }

    final now = server.now();
    final referensi =
        'TRX-QRS-${DateFormat('yyyyMMdd').format(now)}-${(now.millisecondsSinceEpoch % 10000).toString().padLeft(4, '0')}';
    await accounts.debit(
      userId: userId,
      rekeningId: r.rekening.id,
      transaksi: Transaksi(
        id: 'qris-${now.millisecondsSinceEpoch}',
        rekeningId: r.rekening.id,
        judul: r.merchant.nama,
        keterangan: r.catatan.isEmpty ? 'Pembayaran QRIS' : r.catatan,
        waktu: now,
        nominal: r.nominal,
        arah: ArahTransaksi.keluar,
        kategori: KategoriTransaksi.qris,
        referensi: referensi,
        label: 'QRIS',
        metode: 'QRIS Tabungan Siswa',
        pihak: '${r.merchant.nama} (${r.merchant.lokasi})',
        catatan: r.catatan.isEmpty ? null : r.catatan,
        ikon: 'restaurant',
      ),
    );
    final saldo = (await accounts.rekening(userId)).firstWhere((x) => x.id == r.rekening.id).saldo;
    return QrisReceipt(
      referensi: referensi,
      waktu: now,
      nominal: r.nominal,
      merchant: r.merchant,
      rekening: r.rekening,
      catatan: r.catatan,
      saldoAkhir: saldo,
    );
  });

  @override
  Future<int> biometricLimit() async =>
      (await server.loadMap('security/limit.json'))['biometrik_maks_tanpa_pin'] as int;

  @override
  Future<List<SampleQr>> samples() async =>
      (await server.loadList('qris/contoh_qr.json'))
          .map((e) => SampleQr(label: e['label'] as String, payload: e['payload'] as String))
          .toList();
}
