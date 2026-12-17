import 'dart:convert';

import 'package:bank_provita/core/accounts/accounts_remote_source.dart';
import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_repository_impl.dart';
import 'package:bank_provita/core/dto/rekening_dto.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/contoh_api.dart';
import '../../helpers/fake_http.dart';

void main() {
  (AccountsRepositoryImpl, FakeHttp) buat(ResponseBody Function(RequestOptions) jawab) {
    final http = FakeHttp(jawab);
    final dio = createDio(baseUrl: 'http://uji.local', readToken: () => 't', onUnauthorized: () {})
      ..httpClientAdapter = http;
    return (AccountsRepositoryImpl(AccountsRemoteSource(dio)), http);
  }

  final periode = Periode(dari: DateTime(2026, 8, 11), sampai: DateTime(2026, 11, 11));

  test('mutasi mengirim filter memakai nama parameter backend', () async {
    final (repo, http) = buat((_) => json(mutasiJson));
    await repo.getMutasi(
      MutasiQuery(
        rekeningId: 'rek-a',
        periode: periode,
        arah: ArahTransaksi.masuk,
        kategori: KategoriTransaksi.setoranTunai,
        cari: ' tunai ',
        page: 2,
      ),
    );
    expect(http.requests.single.path, '/nasabah/rekening/rek-a/mutasi');
    expect(http.requests.single.queryParameters, {
      'dari': '2026-08-11',
      'sampai': '2026-11-11',
      'jenis': 'masuk',
      'kategori': 'setoran_tunai',
      'q': 'tunai',
      'page': 2,
      'per_page': 25,
    });
  });

  group('PDF', () {
    final rekening = rekeningFromJson(rekeningJson);
    ResponseBody file(List<int> bytes, String tipe) => ResponseBody.fromBytes(
      bytes,
      200,
      headers: {
        Headers.contentTypeHeader: [tipe],
      },
    );

    test('diterima dan diberi nama dari rekening & periode', () async {
      final (repo, http) = buat((_) => file(ascii.encode('%PDF-1.7 isi'), 'application/pdf'));
      final koran = (await repo.unduhRekeningKoran(rekening, periode)).getOrThrow();
      expect(koran.namaFile, 'rekening-koran-25041-2026-08-11-2026-11-11.pdf');
      expect(http.requests.single.headers['Accept'], 'application/json');
    });

    test('ditolak bila isinya bukan PDF', () async {
      for (final (bytes, tipe) in [
        (utf8.encode('<html>login</html>'), 'text/html'),
        (utf8.encode('<html>login</html>'), 'application/pdf'),
        (ascii.encode('%PDF-1.7'), 'application/json'),
      ]) {
        final (repo, _) = buat((_) => file(bytes, tipe));
        expect(await repo.unduhRekeningKoran(rekening, periode), isA<Err<RekeningKoran>>());
      }
    });

    test('error validasi JSON tampil sebagai pesan', () async {
      final (repo, _) = buat(
        (_) => json({
          'message': 'x',
          'errors': {
            'dari': ['Rentang tanggal maksimal 3 bulan.'],
          },
        }, status: 422),
      );
      final hasil = await repo.unduhRekeningKoran(rekening, periode);
      expect((hasil as Err).failure.message, 'Rentang tanggal maksimal 3 bulan.');
    });
  });

  test('halaman HTML berstatus 200 bukan daftar kosong, tetapi error', () async {
    final (repo, _) = buat(
      (_) => ResponseBody.fromString(
        '<html></html>',
        200,
        headers: {
          Headers.contentTypeHeader: ['text/html'],
        },
      ),
    );
    expect(((await repo.getRekening()) as Err).failure.type, FailureType.server);
  });

  group('Periode', () {
    test('batas 3 bulan mengikuti subMonthsNoOverflow server', () {
      expect(Periode.batasAwal(DateTime(2026, 5, 31)), DateTime(2026, 2, 28));
      expect(Periode.batasAwal(DateTime(2026, 1, 15)), DateTime(2025, 10, 15));
      expect(Periode(dari: DateTime(2026, 2, 28), sampai: DateTime(2026, 5, 31)).melebihiBatas, isFalse);
      expect(Periode(dari: DateTime(2026, 2, 27), sampai: DateTime(2026, 5, 31)).melebihiBatas, isTrue);
    });

    test('bulan berjalan berhenti di hari ini', () {
      final p = Periode.bulan(DateTime(2026, 12), hariIni: DateTime(2026, 12, 17, 9));
      expect((p.dari, p.sampai), (DateTime(2026, 12), DateTime(2026, 12, 17)));
      final lalu = Periode.bulan(DateTime(2026, 2), hariIni: DateTime(2026, 12, 17));
      expect(lalu.sampai, DateTime(2026, 2, 28));
    });
  });
}
