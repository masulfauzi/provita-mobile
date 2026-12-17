import 'dart:convert';

import 'package:dio/dio.dart';

/// Pengganti `LogInterceptor` yang aman: header tidak pernah dicatat, dan isi
/// request/respons disamarkan kecuali field di [_aman]. Field baru otomatis
/// tersamarkan sampai sengaja ditambahkan ke daftar itu.
class SafeLogInterceptor extends Interceptor {
  new({required this.log});
  final void Function(String message) log;

  static const _aman = {
    'kode', 'sisa_percobaan', 'retry_after', 'current_page', 'per_page', 'last_page', 'total', 'page', //
    'limit', 'dari', 'sampai', 'jenis', 'kategori', 'produk', 'status', 'utama', 'wajib_wali',
    'jenis_nasabah', 'kedaluwarsa', 'berlaku_sampai', 'saldo_per',
  };
  static const _samaran = '***';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final query = options.queryParameters.isEmpty ? '' : ' ?${jsonEncode(redact(options.queryParameters))}';
    final body = options.data == null ? '' : ' ${_teks(options.data)}';
    log('→ ${options.method} ${options.path}$query$body');
    handler.next(options);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    log('← ${response.statusCode} ${response.requestOptions.path} ${_teks(response.data)}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final res = err.response;
    final detail = res == null ? err.type.name : '${res.statusCode} ${_teks(res.data)}';
    log('✗ ${err.requestOptions.method} ${err.requestOptions.path} $detail');
    handler.next(err);
  }

  static String _teks(Object? data) => switch (data) {
    null => '',
    Map() || List<dynamic>() when data is! List<int> => jsonEncode(redact(data)),
    final List<int> bytes => '<${bytes.length} byte>',
    _ => '<${data.runtimeType}>',
  };

  /// Menyamarkan semua nilai di luar daftar aman; bentuk JSON dipertahankan.
  static Object? redact(Object? data) => switch (data) {
    final Map<dynamic, dynamic> map => {
      for (final MapEntry(:key, :value) in map.entries) '$key': _nilai('$key', value),
    },
    final List<dynamic> list => list.map((v) => v is Map || v is List ? redact(v) : _samaran).toList(),
    _ => _samaran,
  };

  static Object? _nilai(String key, Object? value) {
    if (value == null) return null;
    if (value is Map || value is List) return redact(value);
    return _aman.contains(key) ? value : _samaran;
  }
}
