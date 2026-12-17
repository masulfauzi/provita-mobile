import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

/// Adapter HTTP palsu: mencatat request lalu menolak koneksi (backend belum ada).
class _RecordingAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) {
    requests.add(options);
    throw DioException.connectionError(requestOptions: options, reason: 'backend belum tersedia');
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('DATA_SOURCE=api memanggil API_BASE_URL tanpa mengubah provider layar', () async {
    final adapter = _RecordingAdapter();
    final container = ProviderContainer(
      overrides: [...await testOverrides(env: testEnv.copyWith(dataSource: DataSource.api))],
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    container.read(dioProvider).httpClientAdapter = adapter;
    await container.read(sessionProvider.notifier).start(const Session(token: 'tok', nasabah: siswa));

    // Provider yang sama yang dipakai layar beranda.
    await expectLater(
      container.read(rekeningListProvider.future),
      throwsA(isA<Failure>().having((f) => f.type, 'type', FailureType.network)),
    );
    final request = adapter.requests.single;
    expect(request.uri.toString(), 'http://localhost/api/v1/nasabah/rekening');
    expect(request.headers['Authorization'], 'Bearer tok');
  });
}
