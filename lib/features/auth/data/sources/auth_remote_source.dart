import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:dio/dio.dart';

/// `POST /auth/token` (Sanctum) lalu `GET /me` untuk profil nasabah.
class AuthRemoteSource implements AuthSource {
  AuthRemoteSource(this.dio, {required this.deviceName});
  final Dio dio;
  final Future<String> Function() deviceName;

  @override
  Future<Session> login({required String nomorInduk, required String pin, required Peran peran}) async {
    final Response<dynamic> res;
    try {
      res = await dio.post<dynamic>(
        '/auth/token',
        data: {'username': nomorInduk, 'password': pin, 'device_name': await deviceName()},
      );
    } on DioException catch (e) {
      // Laravel mengembalikan 422 untuk kredensial salah.
      if (e.response?.statusCode == 422) throw const Failure.wrongPin();
      rethrow;
    }
    final token = (res.data as Map<String, dynamic>)['token'] as String;
    final me = await dio.get<dynamic>('/me', options: Options(headers: {'Authorization': 'Bearer $token'}));
    return Session(token: token, nasabah: Nasabah.fromJson(unwrapData<Map<String, dynamic>>(me)));
  }

  @override
  Future<Session> loginWithBiometric(String nomorInduk) async =>
      throw const Failure(FailureType.validation, 'Login biometrik belum didukung server. Masuk dengan PIN.');
}
