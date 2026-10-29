import 'package:bank_provita/features/qris/domain/qris_parser.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Payload dari assets/mock/qris/contoh_qr.json.
  final statis = [
    '00020101021126640018ID.SCH.BANKPROVITA011993600008123456789010208304050600303UMI',
    '51430014ID.CO.QRIS.WWW0214ID1020304050600303UMI5204581253033605802ID5913Kantin Bu Sri',
    '6008SEMARANG610550241630432F9',
  ].join();

  group('QrisParser.parse', () {
    test('membaca QRIS statis yang valid', () {
      final p = QrisParser.parse(statis);
      expect(p.isDynamic, isFalse);
      expect(p.nmid, 'ID102030405060');
      expect(p.merchantName, 'Kantin Bu Sri');
      expect(p.city, 'SEMARANG');
      expect(p.amount, isNull);
      expect(p.merchantCategoryCode, '5812');
    });

    test('membaca QRIS dinamis hasil encode beserta nominal', () {
      final raw = QrisParser.encode(merchantName: 'Koperasi Siswa', nmid: 'ID102030405061', amount: 12000);
      final p = QrisParser.parse(raw);
      expect(p.isDynamic, isTrue);
      expect(p.amount, 12000);
      expect(p.nmid, 'ID102030405061');
    });

    test('CRC16 sesuai standar (CCITT-FALSE)', () {
      expect(QrisParser.crc16('123456789'), '29B1');
    });

    test('menolak CRC yang salah', () {
      final rusak = '${statis.substring(0, statis.length - 4)}0000';
      expect(() => QrisParser.parse(rusak), throwsA(isA<QrisFormatException>()));
    });

    test('menolak payload bukan QRIS', () {
      expect(() => QrisParser.parse('https://contoh.com'), throwsA(isA<QrisFormatException>()));
      expect(() => QrisParser.parse(''), throwsA(isA<QrisFormatException>()));
      expect(QrisParser.isValid('bankprovita://transfer?rek=1'), isFalse);
    });

    test('menolak TLV terpotong', () {
      expect(() => QrisParser.parseTlv('000201015'), throwsA(isA<QrisFormatException>()));
    });

    test('menolak mata uang selain Rupiah', () {
      final raw = QrisParser.encode(merchantName: 'X', nmid: 'ID1').replaceFirst('5303360', '5303840');
      final body = raw.substring(0, raw.length - 4);
      expect(() => QrisParser.parse(body + QrisParser.crc16(body)), throwsA(isA<QrisFormatException>()));
    });
  });
}
