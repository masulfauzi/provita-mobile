import 'package:bank_provita/core/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('pinLemah', () {
    test('menolak angka sama, berurutan, dan pola berulang', () {
      expect(Validators.pinLemah('111111'), isNotNull);
      expect(Validators.pinLemah('123456'), isNotNull);
      expect(Validators.pinLemah('654321'), isNotNull);
      expect(Validators.pinLemah('890123'), isNotNull);
      expect(Validators.pinLemah('121212'), isNotNull);
      expect(Validators.pinLemah('147147'), isNotNull);
    });

    test('menolak tanggal lahir DDMMYY', () {
      expect(Validators.pinLemah('140309', tanggalLahir: DateTime(2009, 3, 14)), isNotNull);
    });

    test('menerima PIN kuat', () {
      expect(Validators.pinLemah('274915'), isNull);
      expect(Validators.pinLemah('580362', tanggalLahir: DateTime(2009, 3, 14)), isNull);
    });

    test('menolak format salah', () {
      expect(Validators.pinLemah('12345'), isNotNull);
      expect(Validators.pinLemah('abcdef'), isNotNull);
    });
  });

  test('nomorInduk', () {
    expect(Validators.nomorInduk(''), isNotNull);
    expect(Validators.nomorInduk('12ab'), isNotNull);
    expect(Validators.nomorInduk('0075849201'), isNull);
  });
}
