import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/logging/app_logger.dart';
import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/network/safe_log_interceptor.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dipanggil saat API menjawab 401 untuk token sesi yang sedang aktif;
/// di-override di app untuk logout.
final unauthorizedHandlerProvider = Provider<void Function()>((ref) => () {});

final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(envProvider);
  return createDio(
    baseUrl: env.apiBaseUrl,
    // Token diambil dari sesi di memori, bukan dari penyimpanan: selama aplikasi
    // terkunci tidak ada request yang membawa token.
    readToken: () => ref.read(sessionProvider)?.token,
    onUnauthorized: () => ref.read(unauthorizedHandlerProvider)(),
    // Build release tidak pernah mencatat isi request, flavor apa pun.
    log: kDebugMode && !env.isProd ? AppLogger.d : null,
  );
});

Dio createDio({
  required String baseUrl,
  required String? Function() readToken,
  required void Function() onUnauthorized,
  void Function(String message)? log,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      sendTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(readToken: readToken, onUnauthorized: onUnauthorized),
    if (log != null) SafeLogInterceptor(log: log),
    ErrorInterceptor(),
  ]);
  return dio;
}

/// Endpoint publik (login, aktivasi): tanpa token, dan 401-nya tidak mengakhiri sesi.
Options opsiPublik() => Options(extra: {AuthInterceptor.publik: true});

/// Request dengan token tertentu (cek atau cabut sesi yang belum/tidak lagi aktif).
/// 401-nya ditangani pemanggil.
Options opsiToken(String token) =>
    Options(headers: {'Authorization': 'Bearer $token'}, extra: {AuthInterceptor.publik: true});

/// Menambahkan `Authorization: Bearer <token>`. Backend memakai token tanpa
/// refresh: 401 berarti sesi berakhir → logout.
class AuthInterceptor extends Interceptor {
  new({required this.readToken, required this.onUnauthorized});

  static const publik = 'tanpa_sesi';
  static const _tokenDipakai = 'token_dipakai';

  final String? Function() readToken;
  final void Function() onUnauthorized;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = readToken();
    if (options.extra[publik] != true && token != null) {
      options.headers['Authorization'] = 'Bearer $token';
      options.extra[_tokenDipakai] = token;
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Jawaban 401 yang terlambat dari sesi lama tidak boleh mengakhiri sesi baru.
    final token = err.requestOptions.extra[_tokenDipakai];
    if (err.response?.statusCode == 401 && token != null && token == readToken()) onUnauthorized();
    handler.next(err);
  }
}

/// Mengubah semua error menjadi `Failure` di field `error` DioException.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err.copyWith(error: mapDioError(err)));
  }
}

/// Body respons sebagai objek JSON; selain itu (mis. halaman HTML dari proxy)
/// dianggap respons tidak dikenali.
Map<String, dynamic> jsonBody(Response<dynamic> response) {
  final body = response.data;
  if (body is Map<String, dynamic>) return body;
  throw const FormatException('Respons bukan JSON');
}

/// Helper: ambil `data` dari respons Laravel resource (`{"data": ...}`).
T unwrapData<T>(Response<dynamic> response) {
  final data = jsonBody(response)['data'];
  if (data is T) return data;
  throw const FormatException('Field "data" tidak sesuai');
}
