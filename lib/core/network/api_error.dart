import 'package:bank_provita/core/result/failure.dart';
import 'package:dio/dio.dart';

/// Memetakan error Dio ke [Failure] berbahasa Indonesia.
Failure mapDioError(Object error) {
  if (error is Failure) return error;
  if (error is! DioException) return Failure.unknown('Terjadi kesalahan: $error');

  if (error.error is Failure) return error.error! as Failure;

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const Failure.timeout();
    case DioExceptionType.connectionError:
      return const Failure.network();
    case DioExceptionType.cancel:
      return const Failure.unknown('Permintaan dibatalkan.');
    case DioExceptionType.badCertificate:
      return const Failure(FailureType.server, 'Sertifikat server tidak valid.');
    case DioExceptionType.badResponse:
    case DioExceptionType.unknown:
      break;
  }

  final status = error.response?.statusCode;
  final data = error.response?.data;
  final serverMessage = data is Map ? data['message'] as String? : null;
  return switch (status) {
    401 => const Failure.unauthorized(),
    403 => Failure(FailureType.unauthorized, serverMessage ?? 'Akses ditolak.'),
    404 => Failure(FailureType.notFound, serverMessage ?? 'Data tidak ditemukan.'),
    422 => Failure(FailureType.validation, serverMessage ?? 'Data yang dikirim tidak valid.'),
    429 => const Failure(FailureType.server, 'Terlalu banyak percobaan. Tunggu sebentar.'),
    final int s when s >= 500 => Failure(
      FailureType.server,
      'Server Bank Provita sedang bermasalah ($s). Coba lagi nanti.',
      code: 'HTTP_$s',
    ),
    _ => const Failure.network(),
  };
}
