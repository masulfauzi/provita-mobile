import 'package:bank_provita/core/accounts/accounts_mock_source.dart';
import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_repository_impl.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/test_app.dart';

class _MockSource extends Mock implements AccountsSource;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AccountsRepositoryImpl', () {
    late _MockSource source;
    late AccountsRepositoryImpl repo;

    setUp(() {
      source = _MockSource();
      repo = AccountsRepositoryImpl(source);
    });

    test('membungkus data sukses ke Success', () async {
      when(source.getRekening).thenAnswer(
        (_) async => [
          const Rekening(
            id: '1',
            nomor: '0075849201',
            nama: 'Tabungan',
            jenis: JenisRekening.reguler,
            saldo: 1000,
          ),
        ],
      );
      final result = await repo.getRekening();
      expect(result, isA<Success<List<Rekening>>>());
      expect(result.valueOrNull!.single.saldo, 1000);
    });

    test('memetakan DioException ke Failure berbahasa Indonesia', () async {
      when(source.getRekening).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/rekening'),
          type: DioExceptionType.connectionError,
        ),
      );
      final result = await repo.getRekening();
      expect(result, isA<Err<List<Rekening>>>());
      final failure = (result as Err<List<Rekening>>).failure;
      expect(failure.type, FailureType.network);
      expect(failure.message, contains('Koneksi terputus'));
    });

    test('memetakan HTTP 401 ke unauthorized', () async {
      when(source.getRekening).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: '/rekening'),
          type: DioExceptionType.badResponse,
          response: Response(requestOptions: RequestOptions(path: '/rekening'), statusCode: 401),
        ),
      );
      final result = await repo.getRekening();
      expect((result as Err<List<Rekening>>).failure.type, FailureType.unauthorized);
    });
  });

  group('AccountsMockSource', () {
    late MockServer server;
    late AccountsMockSource source;

    setUp(() {
      server = instantMockServer();
      source = AccountsMockSource(server, currentUserId: () => siswa.id);
    });

    test('nasabah siswa memiliki banyak rekening', () async {
      final list = await source.getRekening();
      expect(list.length, greaterThanOrEqualTo(2));
      expect(list.where((r) => r.jenis == JenisRekening.berjangka), isNotEmpty);
    });

    test('mutasi berhalaman dan bisa difilter', () async {
      final now = server.now();
      final page1 = await source.getMutasi(MutasiQuery(rekeningId: 'rek-01', bulan: now, perPage: 3));
      expect(page1.items, hasLength(lessThanOrEqualTo(3)));
      final masuk = await source.getMutasi(
        MutasiQuery(rekeningId: 'rek-01', bulan: now, arah: ArahTransaksi.masuk, perPage: 50),
      );
      expect(masuk.items.every((t) => t.arah == ArahTransaksi.masuk), isTrue);
    });

    test('skenario kosong mengembalikan daftar kosong', () async {
      server.scenario = MockScenario.kosong;
      final page = await source.getMutasi(MutasiQuery(rekeningId: 'rek-01', bulan: server.now()));
      expect(page.items, isEmpty);
    });
  });
}
