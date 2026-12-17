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

  test('noHp memakai aturan server: 08 + 8–11 digit', () {
    expect(Validators.noHp(''), isNotNull);
    expect(Validators.noHp('0812345'), 'Format No. HP tidak valid.');
    expect(Validators.noHp('02412345678'), isNotNull);
    expect(Validators.noHp('0812345678901234'), isNotNull);
    expect(Validators.noHp('+62 812-3456-7890'), isNull);
  });

  test('passwordBaru', () {
    expect(Validators.passwordBaru('Ab1'), 'Password minimal 8 karakter.');
    expect(Validators.passwordBaru('abcdefgh'), 'Password harus mengandung huruf dan angka.');
    expect(Validators.passwordBaru('12345678'), 'Password harus mengandung huruf dan angka.');
    expect(Validators.passwordBaru('NSB00123', terlarang: ['NSB00123']), contains('tidak boleh sama'));
    expect(Validators.passwordBaru('Provita2026', terlarang: ['', '25041']), isNull);
  });
}
