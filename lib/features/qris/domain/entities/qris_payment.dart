import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/features/qris/domain/entities/merchant_info.dart';

/// Permintaan bayar QRIS (simulasi; belum ada di backend).
class QrisPaymentRequest {
  const QrisPaymentRequest({
    required this.payloadRaw,
    required this.merchant,
    required this.rekening,
    required this.nominal,
    this.catatan = '',
    this.pin,
    this.biometric = false,
  });

  final String payloadRaw;
  final MerchantInfo merchant;
  final Rekening rekening;
  final int nominal;
  final String catatan;
  final String? pin;

  /// Disetujui dengan biometrik (hanya untuk nominal kecil).
  final bool biometric;
}

/// Resi pembayaran QRIS.
class QrisReceipt {
  const QrisReceipt({
    required this.referensi,
    required this.waktu,
    required this.nominal,
    required this.merchant,
    required this.rekening,
    this.biaya = 0,
    this.catatan = '',
    this.saldoAkhir,
  });

  final String referensi;
  final DateTime waktu;
  final int nominal;
  final int biaya;
  final MerchantInfo merchant;
  final Rekening rekening;
  final String catatan;
  final int? saldoAkhir;
}

/// QR contoh untuk demo di emulator tanpa kamera.
class SampleQr {
  const SampleQr({required this.label, required this.payload});
  final String label;
  final String payload;
}
