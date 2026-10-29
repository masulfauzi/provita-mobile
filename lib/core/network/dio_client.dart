import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/logging/app_logger.dart';
import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dipanggil saat API mengembalikan 401; di-override di app untuk logout.
final unauthorizedHandlerProvider = Provider<void Function()>((ref) => () {});

final dioProvider = Provider<Dio>((ref) {
  final env = ref.watch(envProvider);
  final dio = Dio(
    BaseOptions(
      baseUrl: env.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.addAll([
    AuthInterceptor(
      readToken: () => ref.read(secureStoreProvider).readToken(),
      onUnauthorized: () => ref.read(unauthorizedHandlerProvider)(),
    ),
    if (!env.isProd)
      LogInterceptor(requestBody: true, responseBody: true, logPrint: (o) => AppLogger.d(o.toString())),
    ErrorInterceptor(),
  ]);
  return dio;
});

/// Menambahkan `Authorization: Bearer <token>` (Laravel Sanctum).
/// Backend memakai token tanpa refresh: 401 berarti sesi berakhir → logout.
class AuthInterceptor extends Interceptor {
  new({required this.readToken, required this.onUnauthorized});

  final Future<String?> Function() readToken;
  final void Function() onUnauthorized;

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final isLogin = err.requestOptions.path.endsWith('/auth/token');
    if (err.response?.statusCode == 401 && !isLogin) onUnauthorized();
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

/// Helper: ambil `data` dari respons Laravel resource (`{"data": ...}`).
T unwrapData<T>(Response<dynamic> response) {
  final body = response.data;
  if (body is Map<String, dynamic> && body.containsKey('data')) return body['data'] as T;
  return body as T;
}
