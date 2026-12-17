import 'dart:io';

import 'package:bank_provita/core/dto/json_read.dart';
import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/auth/data/sources/aktivasi_dto.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';
import 'package:clock/clock.dart';
import 'package:dio/dio.dart';

/// Login (`POST /nasabah/token`) dan aktivasi dua langkah, semuanya publik.
class AuthRemoteSource implements AuthSource {
  AuthRemoteSource(this.dio, {required this.deviceName});
  final Dio dio;
  final Future<String> Function() deviceName;

  static const _maksNamaPerangkat = 100;

  @override
  Future<Session> login({required String noHp, required String password}) async {
    final nama = await deviceName();
    final res = await dio.post<dynamic>(
      '/nasabah/token',
      data: {
        'no_hp': noHp,
        'password': password,
        'device_name': nama.length > _maksNamaPerangkat ? nama.substring(0, _maksNamaPerangkat) : nama,
      },
      options: opsiPublik(),
    );
    return sessionFromJson(unwrapData(res));
  }

  @override
  Future<HasilCekAktivasi> cekAktivasi({
    required String identitas,
    required String noRekening,
    String? kodeAktivasi,
  }) async {
    final res = await dio.post<dynamic>(
      '/nasabah/aktivasi/cek',
      data: {'identitas': identitas, 'no_rekening': noRekening, 'kode_aktivasi': ?kodeAktivasi},
      options: opsiPublik(),
    );
    return hasilCekFromJson(unwrapData(res), jamServer: _jamServer(res));
  }

  @override
  Future<String> aktivasi({required String token, required AktivasiInput input}) async {
    final res = await dio.post<dynamic>(
      '/nasabah/aktivasi',
      data: input.toJson(token),
      options: opsiPublik(),
    );
    return unwrapData<Map<String, dynamic>>(res).teks('no_hp');
  }

  static DateTime _jamServer(Response<dynamic> res) {
    final date = res.headers.value(HttpHeaders.dateHeader);
    try {
      return date == null ? clock.now() : HttpDate.parse(date);
    } on HttpException {
      return clock.now();
    }
  }
}
