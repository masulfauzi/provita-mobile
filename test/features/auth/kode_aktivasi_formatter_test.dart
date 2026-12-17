import 'package:bank_provita/features/auth/presentation/widgets/kode_aktivasi_formatter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  /// `|` menandai kursor.
  TextEditingValue nilai(String s) => TextEditingValue(
    text: s.replaceFirst('|', ''),
    selection: TextSelection.collapsed(offset: s.indexOf('|')),
  );
  String format(String lama, String baru) {
    final v = const KodeAktivasiFormatter().formatEditUpdate(nilai(lama), nilai(baru));
    return v.text.replaceRange(v.selection.end, v.selection.end, '|');
  }

  test('tanda hubung muncul setelah karakter kelima dan kursor ikut', () {
    expect(format('ABC|', 'ABCd|'), 'ABCD|');
    expect(format('ABCD|', 'ABCDe|'), 'ABCD-E|');
    expect(format('ABCD-E|', 'ABCD-|'), 'ABCD|');
  });

  test('menyunting di tengah tidak melempar kursor ke akhir', () {
    expect(format('ABCD-|EFGH', 'ABCD|EFGH'), 'ABCD|-EFGH');
    expect(format('A|CD-EFGH', 'AB|CD-EFGH'), 'AB|CD-EFGH');
  });

  test('karakter kesembilan dan seterusnya dibuang', () {
    expect(format('ABCD-EFGH|', 'ABCD-EFGHJ|'), 'ABCD-EFGH|');
  });
}
