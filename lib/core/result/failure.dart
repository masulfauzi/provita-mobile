/// Jenis kegagalan yang dikenali aplikasi.
enum FailureType {
  network,
  timeout,
  unauthorized,
  wrongPin,
  locked,
  insufficientBalance,
  invalidQr,
  validation,
  notFound,
  server,
  unknown,
}

/// Kegagalan dengan pesan berbahasa Indonesia yang siap ditampilkan ke pengguna.
class Failure implements Exception {
  const new(this.type, this.message, {this.code});

  const new network()
    : this(
        FailureType.network,
        'Koneksi terputus. Periksa internet sekolah atau data selulermu, lalu coba lagi.',
        code: 'ERR_NETWORK_GATEWAY_504',
      );

  const new timeout() : this(FailureType.timeout, 'Server terlalu lama merespons. Coba lagi sebentar lagi.');

  const new unauthorized() : this(FailureType.unauthorized, 'Sesi berakhir. Silakan masuk kembali.');

  const new wrongPin({int? sisaPercobaan})
    : this(
        FailureType.wrongPin,
        sisaPercobaan == null ? 'PIN salah.' : 'PIN salah. Sisa $sisaPercobaan kali percobaan.',
      );

  const new insufficientBalance() : this(FailureType.insufficientBalance, 'Saldo tabungan tidak cukup.');

  const new invalidQr()
    : this(
        FailureType.invalidQr,
        'Kode QR tidak valid, rusak, atau belum terdaftar di sistem merchant Bank Provita.',
      );

  const new unknown([String message = 'Terjadi kesalahan. Coba lagi.']) : this(FailureType.unknown, message);

  final FailureType type;
  final String message;
  final String? code;

  @override
  String toString() => 'Failure($type, $message)';
}
