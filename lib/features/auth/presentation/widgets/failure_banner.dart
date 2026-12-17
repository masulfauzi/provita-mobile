import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/utils/retry_lock.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';

/// Pesan gagal login/aktivasi: sisa percobaan, atau hitung mundur saat dibatasi.
class FailureBanner extends StatelessWidget {
  const FailureBanner({required this.failure, this.lock, super.key});
  final Failure failure;
  final RetryLock? lock;

  @override
  Widget build(BuildContext context) {
    final detail = switch (failure) {
      Failure(retryAfter: != null) =>
        (lock?.sisaDetik ?? 0) > 0 ? 'Coba lagi dalam ${lock!.sisaTeks}.' : 'Silakan coba lagi sekarang.',
      Failure(sisaPercobaan: 0) => 'Tidak ada sisa percobaan. Tunggu sebentar sebelum mencoba lagi.',
      Failure(sisaPercobaan: final int sisa) => 'Sisa $sisa kali percobaan.',
      _ => null,
    };
    return MessageBanner(
      message: failure.message,
      detail: detail,
      tone: failure.kode == null && failure.retryAfter == null ? BannerTone.error : BannerTone.warning,
    );
  }
}
