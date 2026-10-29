import 'dart:math';

import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeBundle extends CachingAssetBundle {
  _FakeBundle(this.files);
  final Map<String, String> files;
  int loads = 0;

  @override
  Future<ByteData> load(String key) async => throw UnimplementedError();

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    loads++;
    final value = files[key];
    if (value == null) throw StateError('Aset $key tidak ada');
    return value;
  }
}

void main() {
  late _FakeBundle bundle;
  late MockServer server;

  setUp(() {
    bundle = _FakeBundle({'assets/mock/demo/data.json': '[{"id": 1}, {"id": 2}]'});
    server = MockServer(bundle: bundle, minDelay: Duration.zero, maxDelay: Duration.zero);
  });

  test('memuat JSON dari assets/mock dan meng-cache-nya', () async {
    final list = await server.loadList('demo/data.json');
    expect(list, hasLength(2));
    await server.loadList('demo/data.json');
    expect(bundle.loads, 1);
  });

  test('delay acak berada di rentang 300–800 ms', () {
    final s = MockServer(bundle: bundle, random: Random(1));
    for (var i = 0; i < 50; i++) {
      final d = s.nextDelay.inMilliseconds;
      expect(d, inInclusiveRange(300, 800));
    }
  });

  test('skenario koneksi_error melempar Failure.network', () async {
    server.scenario = MockScenario.koneksiError;
    expect(
      () => server.request(() => 1),
      throwsA(isA<Failure>().having((f) => f.type, 'type', FailureType.network)),
    );
  });

  test('skenario normal menjalankan body', () async {
    expect(await server.request(() => 42), 42);
  });

  test('state in-memory hilang setelah reset', () async {
    server.state<List<int>>('angka', () => [1]).add(2);
    expect(server.state<List<int>>('angka', () => []), [1, 2]);
    server.reset();
    expect(server.state<List<int>>('angka', () => []), isEmpty);
  });

  test('MockScenario.fromName', () {
    expect(MockScenario.fromName('saldoKurang'), MockScenario.saldoKurang);
    expect(MockScenario.fromName('tidak-ada'), MockScenario.normal);
  });
}
