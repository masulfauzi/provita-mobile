import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:dio/dio.dart';

/// Pemeriksaan dan pencabutan token di luar sesi yang sedang aktif.
abstract interface class SessionSource {
  /// `GET /nasabah/me`: memastikan [token] masih berlaku.
  Future<Nasabah> me(String token);

  /// `DELETE /nasabah/token`: mencabut [token] itu saja.
  Future<void> revoke(String token);
}

class SessionRemoteSource implements SessionSource {
  new(this._dio);

  /// Dibaca saat dipakai: `dioProvider` sendiri bergantung pada sesi.
  final Dio Function() _dio;

  @override
  Future<Nasabah> me(String token) async =>
      nasabahFromJson(unwrapData(await _dio().get<dynamic>('/nasabah/me', options: opsiToken(token))));

  @override
  Future<void> revoke(String token) => _dio().delete<void>('/nasabah/token', options: opsiToken(token));
}

class SessionMockSource implements SessionSource {
  new(this.store);
  final MockNasabahStore store;

  @override
  Future<Nasabah> me(String token) =>
      store.server.request(() async => nasabahFromJson(await store.me(token)));

  @override
  Future<void> revoke(String token) => store.cabutToken(token);
}
