/// Jenis kegagalan yang dikenali aplikasi.
enum FailureType {
  network,
  timeout,
  unauthorized,
  forbidden,
  conflict,
  rateLimited,
  wrongPin,
  locked,
  insufficientBalance,
  invalidQr,
  validation,
  notFound,
  server,
  unknown,
}

/// `kode` yang dikirim backend bersama error tertentu.
abstract final class KodeError {
  static const verifikasiDiperlukan = 'VERIFIKASI_DIPERLUKAN';
  static const sudahAktivasi = 'SUDAH_AKTIVASI';
}

/// Kegagalan dengan pesan berbahasa Indonesia yang siap ditampilkan ke pengguna.
class Failure implements Exception {
  const new(
    this.type,
    this.message, {
    this.code,
    this.kode,
    this.fieldErrors = const {},
    this.sisaPercobaan,
    this.retryAfter,
  });

  const new network()
    : this(
        FailureType.network,
        'Koneksi terputus. Periksa internet sekolah atau data selulermu, lalu coba lagi.',
        code: 'ERR_NETWORK',
      );

  const new timeout() : this(FailureType.timeout, 'Server terlalu lama merespons. Coba lagi sebentar lagi.');

  const new unauthorized() : this(FailureType.unauthorized, 'Sesi berakhir. Silakan masuk kembali.');

  /// Server menjawab, tetapi isinya bukan bentuk yang disepakati.
  const new badResponse()
    : this(
        FailureType.server,
        'Respons server tidak dikenali. Coba lagi, atau perbarui aplikasi bila terus terjadi.',
        code: 'ERR_RESPONSE',
      );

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

  /// Kode teknis untuk ditampilkan kecil di layar error.
  final String? code;

  /// `kode` dari backend, lihat [KodeError].
  final String? kode;

  /// Pesan validasi pertama per field (`errors` pada respons 422).
  final Map<String, String> fieldErrors;

  /// Sisa percobaan login/aktivasi sebelum dikunci.
  final int? sisaPercobaan;

  /// Lama menunggu sebelum boleh mencoba lagi (429).
  final Duration? retryAfter;

  @override
  String toString() => 'Failure($type, $message)';
}
