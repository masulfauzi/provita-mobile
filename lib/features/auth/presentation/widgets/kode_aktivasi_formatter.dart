import 'package:bank_provita/core/utils/formatters.dart';
import 'package:flutter/services.dart';

/// Menampilkan kode aktivasi sebagai `XXXX-XXXX` selagi diketik atau ditempel,
/// apa pun spasi, tanda hubung, dan besar/kecil hurufnya.
class KodeAktivasiFormatter extends TextInputFormatter {
  const KodeAktivasiFormatter();

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final semua = normalisasiKode(newValue.text);
    final kode = semua.length > panjangKode ? semua.substring(0, panjangKode) : semua;
    final kursor = newValue.selection.isValid ? newValue.selection.end : newValue.text.length;
    final sebelum = normalisasiKode(newValue.text.substring(0, kursor)).length.clamp(0, kode.length);
    return TextEditingValue(
      text: tampilanKode(kode),
      selection: TextSelection.collapsed(offset: sebelum > panjangKode ~/ 2 ? sebelum + 1 : sebelum),
    );
  }
}
