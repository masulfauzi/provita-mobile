import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/network/safe_log_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/contoh_api.dart';
import '../../helpers/fake_http.dart';

void main() {
  late String? token;
  late int logout;
  late List<String> log;

  setUp(() {
    token = 'tok-1';
    logout = 0;
    log = [];
  });

  (Dio, FakeHttp) buat(FakeHttp http) => (
    createDio(
      baseUrl: 'http://uji.local/api/v1',
      readToken: () => token,
      onUnauthorized: () => logout++,
      log: log.add,
    )..httpClientAdapter = http,
    http,
  );

  group('token', () {
    test('dikirim bersama Accept JSON', () async {
      final (dio, http) = buat(FakeHttp((_) => json({'data': null})));
      await dio.get<dynamic>('/nasabah/me');
      expect(http.requests.single.headers['Authorization'], 'Bearer tok-1');
      expect(http.requests.single.headers['Accept'], 'application/json');
    });

    test('tidak dikirim ke endpoint publik atau tanpa sesi', () async {
      final (dio, http) = buat(FakeHttp((_) => json({})));
      await dio.post<dynamic>('/nasabah/token', options: opsiPublik());
      token = null;
      await dio.get<dynamic>('/nasabah/me');
      expect(http.requests.every((r) => !r.headers.containsKey('Authorization')), isTrue);
    });
  });

  group('401', () {
    test('mengakhiri sesi yang sedang aktif', () async {
      final (dio, _) = buat(FakeHttp((_) => json({'message': 'Unauthenticated.'}, status: 401)));
      await expectLater(dio.get<dynamic>('/nasabah/rekening'), throwsA(isA<DioException>()));
      expect(logout, 1);
    });

    test('dari login atau pemeriksaan token tidak mengakhiri sesi', () async {
      final (dio, _) = buat(FakeHttp((_) => json({}, status: 401)));
      await expectLater(
        dio.post<dynamic>('/nasabah/token', options: opsiPublik()),
        throwsA(isA<DioException>()),
      );
      await expectLater(
        dio.get<dynamic>('/nasabah/me', options: opsiToken('lama')),
        throwsA(isA<DioException>()),
      );
      expect(logout, 0);
    });

    test('yang terlambat dari sesi lama tidak mengeluarkan sesi baru', () async {
      final (dio, _) = buat(
        FakeHttp((_) {
          token = 'tok-2';
          return json({}, status: 401);
        }),
      );
      await expectLater(dio.get<dynamic>('/nasabah/rekening'), throwsA(isA<DioException>()));
      expect(logout, 0);
    });
  });

  group('log', () {
    test('tidak memuat password, token, header, maupun data pribadi', () async {
      final (dio, _) = buat(FakeHttp((r) => json(r.path.endsWith('token') ? tokenJson : mutasiJson)));
      await dio.post<dynamic>(
        '/nasabah/token',
        data: {'no_hp': '081234567890', 'password': 'Provita2026', 'device_name': 'HP Rizky'},
        options: opsiPublik(),
      );
      await dio.get<dynamic>('/nasabah/rekening/a/mutasi', queryParameters: {'q': 'Slamet', 'page': 2});
      final semua = log.join('\n');
      for (final rahasia in [
        'Provita2026', '081234567890', '12|rahasia', 'tok-1', 'Bearer', 'Authorization', 'Rizky', //
        'Slamet', '200000', '2562770', 'Dewi', '25041', '0F3A9C21',
      ]) {
        expect(semua, isNot(contains(rahasia)), reason: rahasia);
      }
      // Bentuk dan nilai teknis tetap berguna untuk debugging.
      expect(semua, contains('"page":2'));
      expect(semua, contains('"kategori":"setoran_tunai"'));
    });

    test('isi error 422 juga disamarkan', () async {
      final (dio, _) = buat(
        FakeHttp(
          (_) => json({
            'message': 'x',
            'errors': {
              'wali_hp': ['081298765432 salah'],
            },
            'sisa_percobaan': 2,
          }, status: 422),
        ),
      );
      await expectLater(dio.put<dynamic>('/nasabah/profil'), throwsA(isA<DioException>()));
      expect(log.join(), isNot(contains('081298765432')));
      expect(log.join(), contains('"sisa_percobaan":2'));
    });

    test('daftar nilai polos ikut disamarkan', () {
      expect(
        SafeLogInterceptor.redact({
          'nomor_rekening': ['25041'],
          'kode': 'X',
        }),
        {
          'nomor_rekening': ['***'],
          'kode': 'X',
        },
      );
    });
  });
}
