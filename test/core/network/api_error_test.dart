import 'dart:convert';

import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('422 login membawa pesan field dan sisa percobaan', () {
    final f = failureFromResponse(422, {
      'message': 'No. HP atau password salah.',
      'errors': {
        'no_hp': ['No. HP atau password salah.'],
      },
      'sisa_percobaan': 3,
    });
    expect(f.type, FailureType.validation);
    expect(f.message, 'No. HP atau password salah.');
    expect(f.fieldErrors, {'no_hp': 'No. HP atau password salah.'});
    expect(f.sisaPercobaan, 3);
  });

  test('422 banyak field memakai pesan pertama, bukan "(and 2 more errors)"', () {
    final f = failureFromResponse(422, {
      'message': 'Kode pos berisi 5 angka. (and 1 more error)',
      'errors': {
        'kode_pos': ['Kode pos berisi 5 angka.', 'lain'],
        'wali_nama': ['Nama orang tua/wali wajib diisi.'],
      },
    });
    expect(f.message, 'Kode pos berisi 5 angka.');
    expect(f.fieldErrors['wali_nama'], 'Nama orang tua/wali wajib diisi.');
  });

  test('403 dan 409 aktivasi membawa kode', () {
    final habis = failureFromResponse(403, {'message': 'Habis.', 'kode': 'VERIFIKASI_DIPERLUKAN'});
    expect((habis.type, habis.kode), (FailureType.forbidden, KodeError.verifikasiDiperlukan));
    final sudah = failureFromResponse(409, {'message': 'Sudah.', 'kode': 'SUDAH_AKTIVASI'});
    expect((sudah.type, sudah.kode), (FailureType.conflict, KodeError.sudahAktivasi));
  });

  test('429 memakai retry_after, lalu header, lalu 1 menit', () {
    Duration? tunggu(Object? body, [String? header]) =>
        failureFromResponse(429, body, retryAfterHeader: header).retryAfter;
    expect(tunggu({'retry_after': 45}, '50'), const Duration(seconds: 45));
    expect(tunggu({'message': 'Too Many Attempts.'}, '12'), const Duration(seconds: 12));
    expect(tunggu(null), const Duration(minutes: 1));
    expect(failureFromResponse(429, {'message': 'Too Many Attempts.'}).message, isNot(contains('Too Many')));
  });

  test('body error berupa byte (unduhan PDF) tetap terbaca', () {
    final f = failureFromResponse(
      422,
      utf8.encode(
        jsonEncode({
          'message': 'x',
          'errors': {
            'dari': ['Rentang tanggal maksimal 3 bulan.'],
          },
        }),
      ),
    );
    expect(f.message, 'Rentang tanggal maksimal 3 bulan.');
  });

  test('halaman HTML, 5xx, dan bentuk JSON salah tidak membocorkan isi teknis', () {
    expect(failureFromResponse(502, '<html>nginx</html>').message, isNot(contains('nginx')));
    expect(failureFromResponse(502, '<html>').code, 'HTTP_502');
    expect(mapDioError(const FormatException('saldo=1000')).message, isNot(contains('1000')));
    expect(mapDioError(StateError('rahasia')).message, isNot(contains('rahasia')));
  });

  test('gagal jaringan dan timeout', () {
    DioException e(DioExceptionType t) => DioException(requestOptions: RequestOptions(), type: t);
    expect(mapDioError(e(DioExceptionType.connectionError)).type, FailureType.network);
    expect(mapDioError(e(DioExceptionType.receiveTimeout)).type, FailureType.timeout);
  });
}
