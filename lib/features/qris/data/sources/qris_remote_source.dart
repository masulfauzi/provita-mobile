import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/qris/data/sources/qris_source.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';
import 'package:dio/dio.dart';

/// Kontrak usulan — endpoint QRIS **belum ada di backend** (docs/api-contract.md).
class QrisRemoteSource implements QrisSource {
  QrisRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<MerchantInfo> resolveMerchant(QrisPayload payload) async {
    final res = await dio.post<dynamic>('/qris/inquiry', data: {'payload': payload.raw});
    return MerchantInfo.fromJson(unwrapData<Map<String, dynamic>>(res));
  }

  @override
  Future<String> resolveManualCode(String code) async {
    final res = await dio.get<dynamic>('/qris/kode/$code');
    return unwrapData<Map<String, dynamic>>(res)['payload'] as String;
  }

  @override
  Future<QrisReceipt> pay(QrisPaymentRequest r) async {
    final res = await dio.post<dynamic>(
      '/qris/bayar',
      data: {
        'payload': r.payloadRaw,
        'rekening_id': r.rekening.id,
        'nominal': r.nominal,
        'catatan': r.catatan,
        'pin': r.pin,
        'biometrik': r.biometric,
      },
    );
    final data = unwrapData<Map<String, dynamic>>(res);
    return QrisReceipt(
      referensi: data['referensi'] as String,
      waktu: DateTime.parse(data['waktu'] as String),
      nominal: data['nominal'] as int,
      biaya: data['biaya'] as int? ?? 0,
      merchant: r.merchant,
      rekening: r.rekening,
      catatan: r.catatan,
      saldoAkhir: data['saldo_akhir'] as int?,
    );
  }

  @override
  Future<int> biometricLimit() async => 100000;

  @override
  Future<List<SampleQr>> samples() async => const [];
}
