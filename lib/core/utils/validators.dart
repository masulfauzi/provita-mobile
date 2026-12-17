import 'package:bank_provita/core/utils/formatters.dart';

/// Validasi input umum aplikasi.
abstract final class Validators {
  static String? wajib(String? value, String nama) =>
      (value?.trim() ?? '').isEmpty ? '$nama wajib diisi.' : null;

  /// No. HP setelah dinormalisasi: `08` + 8–11 digit, sama dengan aturan server.
  static String? noHp(String? value, {String nama = 'No. HP'}) =>
      wajib(value, nama) ??
      (RegExp(r'^08\d{8,11}$').hasMatch(normalisasiHp(value!)) ? null : 'Format No. HP tidak valid.');

  /// Kode aktivasi boleh kosong karena server yang menentukan wajib tidaknya.
  /// Kode yang jelas salah ketik ditolak di sini agar tidak menghabiskan percobaan.
  static String? kodeAktivasi(String value) {
    final kode = normalisasiKode(value);
    if (kode.isEmpty) return null;
    if (RegExp('[ILO01]').hasMatch(kode)) return 'Kode aktivasi tidak memakai huruf I, L, O atau angka 0, 1.';
    return kode.length == panjangKode ? null : 'Kode aktivasi berisi $panjangKode huruf dan angka.';
  }

  /// Syarat password baru (aktivasi & ganti password). Syarat yang butuh data
  /// server (mis. NISN) tetap diperiksa server.
  static Map<String, bool> syaratPassword(String password, {Iterable<String> terlarang = const []}) => {
    'Minimal 8 karakter': password.length >= 8,
    'Mengandung huruf dan angka': RegExp('[A-Za-z]').hasMatch(password) && RegExp(r'\d').hasMatch(password),
    'Bukan NIS/NISN, No. HP, atau nomor rekening':
        password.isNotEmpty && !terlarang.where((t) => t.isNotEmpty).contains(password),
  };

  static String? passwordBaru(String? value, {Iterable<String> terlarang = const []}) {
    final v = value ?? '';
    if (v.isEmpty) return 'Password wajib diisi.';
    if (v.length < 8) return 'Password minimal 8 karakter.';
    final gagal = syaratPassword(v, terlarang: terlarang).entries.where((e) => !e.value).firstOrNull;
    if (gagal == null) return null;
    return gagal.key.startsWith('Mengandung')
        ? 'Password harus mengandung huruf dan angka.'
        : 'Password tidak boleh sama dengan NIS/NISN, No. HP, atau nomor rekening.';
  }

  static bool isPinFormat(String pin) => RegExp(r'^\d{6}$').hasMatch(pin);

  /// Mengembalikan alasan bila PIN lemah, atau `null` bila PIN cukup kuat.
  /// Ditolak: angka sama semua (111111), berurutan (123456 / 654321),
  /// pola berulang (121212, 123123), dan tanggal lahir (DDMMYY).
  static String? pinLemah(String pin, {DateTime? tanggalLahir}) {
    if (!isPinFormat(pin)) return 'PIN harus 6 digit angka';
    final digits = pin.split('').map(int.parse).toList();

    if (digits.toSet().length == 1) return 'PIN tidak boleh angka yang sama semua';

    var naik = true;
    var turun = true;
    for (var i = 1; i < digits.length; i++) {
      if (digits[i] != (digits[i - 1] + 1) % 10) naik = false;
      if (digits[i] != (digits[i - 1] + 9) % 10) turun = false;
    }
    if (naik || turun) return 'PIN tidak boleh angka berurutan';

    if (pin.substring(0, 2) * 3 == pin || pin.substring(0, 3) * 2 == pin) {
      return 'PIN tidak boleh pola berulang';
    }

    if (tanggalLahir != null) {
      String two(int n) => n.toString().padLeft(2, '0');
      final d = two(tanggalLahir.day);
      final m = two(tanggalLahir.month);
      final y = two(tanggalLahir.year % 100);
      if ({'$d$m$y', '$y$m$d', '$m$d$y'}.contains(pin)) {
        return 'PIN tidak boleh tanggal lahir';
      }
    }
    return null;
  }
}
