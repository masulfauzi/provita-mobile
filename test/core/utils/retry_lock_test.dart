import 'package:bank_provita/core/utils/retry_lock.dart';
import 'package:clock/clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sisa waktu ditulis dalam menit dan detik', () {
    withClock(Clock.fixed(DateTime(2026)), () {
      String teks(int detik) => RetryLock(Duration(seconds: detik)).sisaTeks;
      expect(teks(0), '0 detik');
      expect(teks(45), '45 detik');
      expect(teks(60), '1 menit');
      expect(teks(3545), '59 menit 5 detik');
      expect(teks(3600), '60 menit');
    });
  });
}
