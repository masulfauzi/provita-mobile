import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';

abstract interface class QrisSource {
  Future<MerchantInfo> resolveMerchant(QrisPayload payload);
  Future<String> resolveManualCode(String code);
  Future<QrisReceipt> pay(QrisPaymentRequest request);
  Future<int> biometricLimit();
  Future<List<SampleQr>> samples();
}
