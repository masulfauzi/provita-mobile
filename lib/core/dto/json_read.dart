import 'package:bank_provita/core/utils/formatters.dart';

/// Pembaca JSON respons API. Field wajib yang hilang melempar [FormatException]
/// (menjadi pesan "respons server tidak dikenali"), field opsional menjadi `null`.
extension JsonRead on Map<String, dynamic> {
  String teks(String key) {
    final v = this[key];
    if (v is String) return v;
    throw FormatException('Field "$key" tidak ada di respons');
  }

  /// `null` juga untuk string kosong.
  String? teksAtauNull(String key) {
    final v = this[key];
    if (v == null) return null;
    final s = v.toString().trim();
    return s.isEmpty ? null : s;
  }

  Map<String, dynamic> objek(String key) {
    final v = this[key];
    if (v is Map<String, dynamic>) return v;
    throw FormatException('Field "$key" bukan objek');
  }

  List<Map<String, dynamic>> daftar(String key) {
    final v = this[key];
    if (v is List) return v.cast<Map<String, dynamic>>().toList();
    throw FormatException('Field "$key" bukan daftar');
  }

  int? bulatAtauNull(String key) => switch (this[key]) {
    final int v => v,
    final String v => int.tryParse(v),
    _ => null,
  };

  /// Nominal string desimal → sen.
  int sen(String key) => keSen(this[key]);

  DateTime waktu(String key) => waktuWib(teks(key));

  DateTime? waktuAtauNull(String key) {
    final s = teksAtauNull(key);
    return s == null ? null : waktuWib(s);
  }

  /// Tanggal `YYYY-MM-DD` tanpa jam.
  DateTime? tanggalAtauNull(String key) {
    final s = teksAtauNull(key);
    final d = s == null ? null : DateTime.tryParse(s);
    return d == null ? null : DateTime(d.year, d.month, d.day);
  }
}
