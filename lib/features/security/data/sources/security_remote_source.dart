import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/security/data/sources/security_source.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';
import 'package:dio/dio.dart';

/// `POST /pin/ubah`, `GET/DELETE /perangkat` sesuai rencana backend;
/// limit harian ditandai *belum ada di backend*.
class SecurityRemoteSource implements SecuritySource {
  SecurityRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<SecurityOverview> getOverview() async {
    final devices = await dio.get<dynamic>('/perangkat');
    final limit = await dio.get<dynamic>('/limit-harian');
    final l = unwrapData<Map<String, dynamic>>(limit);
    return SecurityOverview(
      limitHarian: l['limit'] as int,
      terpakaiHariIni: l['terpakai_hari_ini'] as int,
      pilihanLimit: (l['pilihan'] as List)
          .map((e) => PilihanLimit.fromJson(e as Map<String, dynamic>))
          .toList(),
      perangkat: unwrapData<List<dynamic>>(devices)
          .map((e) => Perangkat.fromJson(e as Map<String, dynamic>))
          .toList(),
      pinTerakhirDiubahHari: l['pin_terakhir_diubah_hari'] as int? ?? 0,
      biometrikMaksTanpaPin: l['biometrik_maks_tanpa_pin'] as int? ?? 100000,
    );
  }

  @override
  Future<void> verifyPin(String pin) => dio.post<void>('/pin/verifikasi', data: {'pin': pin});

  @override
  Future<void> changePin({required String oldPin, required String newPin}) =>
      dio.post<void>('/pin/ubah', data: {'pin_lama': oldPin, 'pin_baru': newPin});

  @override
  Future<void> setLimit(int nominal) => dio.put<void>('/limit-harian', data: {'limit': nominal});

  @override
  Future<void> revokeDevice(String id) => dio.delete<void>('/perangkat/$id');

  @override
  Future<void> revokeOtherDevices() => dio.delete<void>('/perangkat', queryParameters: {'kecuali': 'ini'});
}
