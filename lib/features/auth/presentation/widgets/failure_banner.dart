import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/auth/presentation/providers/retry_lock.dart';
import 'package:flutter/material.dart';

/// Pesan gagal login/aktivasi: sisa percobaan, atau hitung mundur saat dibatasi.
class FailureBanner extends StatelessWidget {
  const FailureBanner({required this.failure, this.lock, super.key});
  final Failure failure;
  final RetryLock? lock;

  @override
  Widget build(BuildContext context) {
    final sisaDetik = lock?.sisaDetik ?? 0;
    final detail = switch (failure) {
      Failure(retryAfter: != null) =>
        sisaDetik > 0 ? 'Coba lagi dalam $sisaDetik detik.' : 'Silakan coba lagi sekarang.',
      Failure(sisaPercobaan: 0) => 'Tidak ada sisa percobaan. Tunggu 1 menit sebelum mencoba lagi.',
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
