import 'package:bank_provita/core/dto/json_read.dart';
import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/profile/data/sources/profile_source.dart';
import 'package:dio/dio.dart';

class ProfileRemoteSource implements ProfileSource {
  ProfileRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<ProfilNasabah> getProfil() async =>
      profilFromJson(unwrapData(await dio.get<dynamic>('/nasabah/profil')));

  @override
  Future<ProfilNasabah> simpanProfil(DataPribadi data) async =>
      profilFromJson(unwrapData(await dio.put<dynamic>('/nasabah/profil', data: data.toJson())));

  @override
  Future<void> gantiPassword({required String lama, required String baru, required String ulangi}) =>
      dio.put<dynamic>(
        '/nasabah/password',
        data: {'password_lama': lama, 'password': baru, 'password_confirmation': ulangi},
      );

  @override
  Future<String> gantiNoHp({required String password, required String noHp, required String ulangi}) async {
    final res = await dio.put<dynamic>(
      '/nasabah/no-hp',
      data: {'password': password, 'no_hp': noHp, 'no_hp_confirmation': ulangi},
    );
    return unwrapData<Map<String, dynamic>>(res).teks('no_hp');
  }

  @override
  Future<String?> hapusAkun({required String password}) async {
    final res = await dio.post<dynamic>('/nasabah/akun/hapus', data: {'password': password});
    // Akun sudah terhapus: pesan yang tidak terbaca tidak boleh dianggap gagal.
    return switch (res.data) {
      {'message': final String pesan} when pesan.isNotEmpty => pesan,
      _ => null,
    };
  }
}
