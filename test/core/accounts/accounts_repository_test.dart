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
            nomor: '25101',
            nama: 'Tabungan',
            jenis: JenisRekening.reguler,
            saldoSen: 100000,
          ),
        ],
      );
      final result = await repo.getRekening();
      expect(result, isA<Success<List<Rekening>>>());
      expect(result.valueOrNull!.single.saldoSen, 100000);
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

    Periode periode() => Periode.tigaBulanTerakhir(source.store.sekarang);

    test('nasabah siswa memiliki banyak rekening, termasuk yang ditutup', () async {
      final list = await source.getRekening();
      expect(list, hasLength(3));
      expect(list.where((r) => r.ditutup), hasLength(1));
    });

    test('mutasi berhalaman tanpa tumpang tindih', () async {
      MutasiQuery q(int page) =>
          MutasiQuery(rekeningId: 'rek-01', periode: periode(), page: page, perPage: 10);
      final satu = await source.getMutasi(q(1));
      final dua = await source.getMutasi(q(2));
      expect(satu.items, hasLength(10));
      expect(satu.hasMore, isTrue);
      expect(satu.items.map((t) => t.id).toSet().intersection(dua.items.map((t) => t.id).toSet()), isEmpty);
    });

    test('filter arah, kategori, dan pencarian digabung; ringkasan tidak berubah', () async {
      final semua = await source.getMutasi(MutasiQuery(rekeningId: 'rek-01', periode: periode()));
      final saring = await source.getMutasi(
        MutasiQuery(
          rekeningId: 'rek-01',
          periode: periode(),
          arah: ArahTransaksi.masuk,
          kategori: KategoriTransaksi.koreksi,
          cari: 'KOREKSI',
        ),
      );
      expect(saring.total, 1);
      expect(saring.ringkasan.totalMasukSen, semua.ringkasan.totalMasukSen);
      final r = semua.ringkasan;
      expect(r.saldoAwalSen + r.totalMasukSen - r.totalKeluarSen, r.saldoAkhirSen);
    });

    test('saldo setelah transaksi terbaru sama dengan saldo rekening', () async {
      final rek = (await source.getRekening()).first;
      final page = await source.getMutasi(MutasiQuery(rekeningId: rek.id, periode: periode()));
      expect(page.items.first.saldoSetelahSen, rek.saldoSen);
    });

    test('aturan server ikut ditiru: rentang, rekening orang lain', () async {
      final sekarang = source.store.sekarang;
      final panjang = Periode(dari: DateTime(sekarang.year - 1), sampai: sekarang);
      await expectLater(
        source.getMutasi(MutasiQuery(rekeningId: 'rek-01', periode: panjang)),
        throwsA(isA<Failure>().having((f) => f.fieldErrors.keys, 'field', ['dari'])),
      );
      await expectLater(
        source.getMutasi(MutasiQuery(rekeningId: 'rek-11', periode: periode())),
        throwsA(isA<Failure>().having((f) => f.type, 'type', FailureType.notFound)),
      );
    });

    test('rekening koran tiruan adalah PDF', () async {
      final koran = await source.unduhRekeningKoran((await source.getRekening()).first, periode());
      expect(String.fromCharCodes(koran.bytes.take(5)), '%PDF-');
    });

    test('skenario kosong mengembalikan daftar kosong', () async {
      server.scenario = MockScenario.kosong;
      final page = await source.getMutasi(MutasiQuery(rekeningId: 'rek-01', periode: periode()));
      expect(page.items, isEmpty);
    });
  });
}
