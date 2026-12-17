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

  /// `45 detik`, `59 menit 5 detik`, `60 menit`; server bisa menahan sampai satu jam.
  String get sisaTeks {
    final menit = sisaDetik ~/ 60;
    final detik = sisaDetik % 60;
    return [if (menit > 0) '$menit menit', if (detik > 0 || menit == 0) '$detik detik'].join(' ');
  }
}
