/// Validasi input umum aplikasi.
abstract final class Validators {
  /// NIS/NISN/NIP/nomor rekening: 5–20 digit angka.
  static String? nomorInduk(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Nomor wajib diisi';
    if (!RegExp(r'^\d{5,20}$').hasMatch(v)) return 'Masukkan 5–20 digit angka';
    return null;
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
