import 'package:clock/clock.dart';

/// Larangan mencoba lagi sampai waktu tertentu, dari `retry_after` server.
class RetryLock {
  RetryLock(Duration lama) : sampai = clock.now().add(lama);
  final DateTime sampai;

  /// Sisa detik, dibulatkan ke atas; 0 berarti boleh mencoba lagi.
  int get sisaDetik {
    final ms = sampai.difference(clock.now()).inMilliseconds;
    return ms <= 0 ? 0 : (ms / 1000).ceil();
  }
}
