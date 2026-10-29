import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/qris/data/sources/qris_source.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';
import 'package:bank_provita/features/qris/domain/qris_repository.dart';

class QrisRepositoryImpl implements QrisRepository {
  QrisRepositoryImpl(this.source);
  final QrisSource source;

  @override
  Future<Result<MerchantInfo>> resolveMerchant(QrisPayload payload) =>
      guardCall(() => source.resolveMerchant(payload));

  @override
  Future<Result<String>> resolveManualCode(String code) => guardCall(() => source.resolveManualCode(code));

  @override
  Future<Result<QrisReceipt>> pay(QrisPaymentRequest request) => guardCall(() => source.pay(request));

  @override
  Future<int> biometricLimit() => source.biometricLimit();

  @override
  Future<List<SampleQr>> samples() => source.samples();
}
