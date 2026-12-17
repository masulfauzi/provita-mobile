import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/auth/data/auth_repository_impl.dart';
import 'package:bank_provita/features/auth/data/sources/auth_remote_source.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_http.dart';

void main() {
  late FakeHttp http;
  late List<String> log;

  AuthRepositoryImpl repo(FakeHttp server) {
    http = server;
    log = [];
    final dio = createDio(
      baseUrl: 'http://uji.local/api/v1',
      readToken: () => null,
      onUnauthorized: () {},
      log: log.add,
    )..httpClientAdapter = http;
    return AuthRepositoryImpl(AuthRemoteSource(dio, deviceName: () async => 'Uji'));
  }

  FakeHttp gagal(Map<String, List<String>> errors, {int? sisa}) =>
      FakeHttp((_) => json({'message': 'x', 'errors': errors, 'sisa_percobaan': ?sisa}, status: 422));

  test('kode_aktivasi hanya dikirim bila diisi', () async {
    final r = repo(
      gagal({
        'identitas': ['x'],
      }),
    );
    await r.cekAktivasi(identitas: '1', noRekening: '2');
    await r.cekAktivasi(identitas: '1', noRekening: '2', kodeAktivasi: 'AYU25K7M');
    expect(http.requests.first.data, {'identitas': '1', 'no_rekening': '2'});
    expect(http.requests.last.data, {'identitas': '1', 'no_rekening': '2', 'kode_aktivasi': 'AYU25K7M'});
  });

  test('kode tidak pernah tercatat di log', () async {
    final r = repo(
      gagal({
        'identitas': ['x'],
      }),
    );
    await r.cekAktivasi(identitas: '1', noRekening: '2', kodeAktivasi: 'AYU25K7M');
    expect(log, isNotEmpty);
    expect(log.join(), isNot(contains('AYU25K7M')));
  });

  test('errors.kode_aktivasi sampai ke Failure tanpa sisa percobaan', () async {
    const pesan = 'Kode aktivasi wajib diisi. Minta kode ke teller Bank Mini.';
    final hasil = await repo(
      gagal({
        'kode_aktivasi': [pesan],
      }),
    ).cekAktivasi(identitas: '1', noRekening: '2');
    final f = hasil.when(success: (_) => fail('seharusnya gagal'), failure: (f) => f);
    expect(f.fieldErrors, {'kode_aktivasi': pesan});
    expect(f.sisaPercobaan, isNull);
  });
}
