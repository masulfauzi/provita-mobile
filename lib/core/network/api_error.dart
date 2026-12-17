import 'dart:convert';

import 'package:bank_provita/core/result/failure.dart';
import 'package:dio/dio.dart';

/// Tunggu default bila server tidak menyebut `Retry-After`.
const _defaultRetryAfter = Duration(minutes: 1);

/// Memetakan error apa pun ke [Failure] berbahasa Indonesia. Detail teknis
/// (isi respons, URL) tidak pernah ikut ke pesan pengguna.
Failure mapDioError(Object error) {
  if (error is Failure) return error;
  // Bentuk JSON tidak sesuai kontrak (DTO / cast gagal).
  if (error is FormatException || error is TypeError) return const Failure.badResponse();
  if (error is! DioException) return const Failure.unknown();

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

  final response = error.response;
  final status = response?.statusCode;
  if (response == null || status == null) {
    return error.error is FormatException ? const Failure.badResponse() : const Failure.network();
  }
  return failureFromResponse(status, response.data, retryAfterHeader: response.headers.value('retry-after'));
}

/// Memetakan status + body error Laravel. Dipakai juga oleh data mock agar
/// keduanya menghasilkan [Failure] yang sama.
Failure failureFromResponse(int status, Object? data, {String? retryAfterHeader}) {
  final body = _decode(data);
  final message = body['message'] is String ? body['message'] as String : null;
  final errors = _fieldErrors(body['errors']);

  return switch (status) {
    401 => const Failure.unauthorized(),
    403 => Failure(FailureType.forbidden, message ?? 'Akses ditolak.', kode: _kode(body)),
    404 => const Failure(FailureType.notFound, 'Data tidak ditemukan.'),
    409 => Failure(FailureType.conflict, message ?? 'Permintaan bentrok.', kode: _kode(body)),
    // `message` Laravel berakhiran "(and 2 more errors)", jadi pakai pesan field.
    422 => Failure(
      FailureType.validation,
      errors.values.firstOrNull ?? message ?? 'Data yang dikirim tidak valid.',
      fieldErrors: errors,
      sisaPercobaan: body['sisa_percobaan'] is int ? body['sisa_percobaan'] as int : null,
    ),
    429 => Failure(
      FailureType.rateLimited,
      'Terlalu banyak percobaan. Tunggu sebentar.',
      retryAfter: _retryAfter(body['retry_after'], retryAfterHeader),
    ),
    503 => const Failure(
      FailureType.server,
      'Layanan Bank Provita sedang dalam pemeliharaan. Coba lagi nanti.',
      code: 'HTTP_503',
    ),
    >= 500 => Failure(
      FailureType.server,
      'Server Bank Provita sedang bermasalah. Coba lagi nanti.',
      code: 'HTTP_$status',
    ),
    _ => Failure(FailureType.unknown, 'Terjadi kesalahan. Coba lagi.', code: 'HTTP_$status'),
  };
}

String? _kode(Map<String, dynamic> body) => body['kode'] is String ? body['kode'] as String : null;

Duration _retryAfter(Object? body, String? header) {
  final detik = body is int ? body : int.tryParse('${body ?? header ?? ''}');
  return detik == null || detik < 1 ? _defaultRetryAfter : Duration(seconds: detik);
}

Map<String, String> _fieldErrors(Object? errors) => {
  if (errors is Map)
    for (final MapEntry(:key, :value) in errors.entries)
      if (value is List && value.isNotEmpty) '$key': '${value.first}' else if (value is String) '$key': value,
};

/// Error unduhan PDF datang sebagai byte karena request memakai `ResponseType.bytes`.
Map<String, dynamic> _decode(Object? data) {
  try {
    final json = switch (data) {
      final List<int> bytes => jsonDecode(utf8.decode(bytes)),
      final String text => jsonDecode(text),
      _ => data,
    };
    return json is Map<String, dynamic> ? json : const {};
  } on FormatException {
    return const {};
  }
}
