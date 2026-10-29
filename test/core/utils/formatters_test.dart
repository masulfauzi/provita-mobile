import 'package:bank_provita/core/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('rupiah', () {
    test('memformat dengan pemisah ribuan titik', () {
      expect(rupiah(1250000), 'Rp 1.250.000');
      expect(rupiah(0), 'Rp 0');
      expect(rupiah(7500), 'Rp 7.500');
    });

    test('rupiahSigned memberi tanda + / -', () {
      expect(rupiahSigned(50000, incoming: true), '+Rp 50.000');
      expect(rupiahSigned(15000, incoming: false), '-Rp 15.000');
    });

    test('rupiahRingkas', () {
      expect(rupiahRingkas(5000), 'Rp 5rb');
      expect(rupiahRingkas(1000000), 'Rp 1 jt');
      expect(rupiahRingkas(1500), 'Rp 1.500');
    });
  });

  group('tanggal', () {
    final now = DateTime(2024, 10, 28, 10);

    test('Hari ini / Kemarin / tanggal', () {
      expect(tanggalRelatif(DateTime(2024, 10, 28, 7), now: now), 'Hari ini');
      expect(tanggalRelatif(DateTime(2024, 10, 27, 23), now: now), 'Kemarin');
      expect(tanggalRelatif(DateTime(2024, 10, 12), now: now), '12 Okt 2024');
    });

    test('waktuLalu', () {
      expect(waktuLalu(now.subtract(const Duration(minutes: 10)), now: now), '10 mnt lalu');
      expect(waktuLalu(DateTime(2024, 10, 27, 7, 15), now: now), 'Kemarin, 07:15');
      expect(waktuLalu(DateTime(2024, 10, 25, 9), now: now), '3 hari lalu');
    });

    test('waktuLengkap', () {
      expect(waktuLengkap(DateTime(2024, 10, 28, 9, 45, 12)), '28 Okt 2024, 09:45:12 WIB');
    });
  });

  test('samarkanNomor & inisial', () {
    expect(samarkanNomor('0075849201'), '0075••••01');
    expect(inisial('Ahmad Faiz Pratama'), 'AF');
    expect(inisial('Budi'), 'B');
  });
}
