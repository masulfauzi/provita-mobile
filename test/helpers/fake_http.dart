import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Server HTTP palsu di bawah Dio: mencatat request dan menjawab lewat [jawab],
/// sehingga interceptor dan pemetaan error yang diuji adalah yang sungguhan.
class FakeHttp implements HttpClientAdapter {
  FakeHttp(this.jawab);

  final FutureOr<ResponseBody> Function(RequestOptions request) jawab;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return await jawab(options);
  }

  @override
  void close({bool force = false}) {}
}

ResponseBody json(Object? body, {int status = 200, Map<String, String> headers = const {}}) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        for (final h in headers.entries) h.key: [h.value],
      },
    );
