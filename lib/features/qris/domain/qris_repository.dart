import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';
import 'package:bank_provita/features/qris/domain/entities/qris_payment.dart';

/// Pembayaran QRIS — **hanya simulasi**. Layanan QRIS sungguhan membutuhkan
/// kerja sama dengan penyelenggara jasa pembayaran berizin Bank Indonesia.
abstract interface class QrisRepository {
  /// Memastikan merchant terdaftar; gagal dengan `FailureType.invalidQr`.
  Future<Result<MerchantInfo>> resolveMerchant(QrisPayload payload);

  /// Mengubah kode bayar manual (NMID / payload) menjadi payload QRIS.
  Future<Result<String>> resolveManualCode(String code);

  Future<Result<QrisReceipt>> pay(QrisPaymentRequest request);

  /// Batas nominal yang boleh disetujui dengan biometrik.
  Future<int> biometricLimit();

  Future<List<SampleQr>> samples();
}
