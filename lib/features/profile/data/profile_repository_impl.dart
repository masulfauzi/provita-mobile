import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/profile/data/sources/profile_source.dart';
import 'package:bank_provita/features/profile/domain/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this.source);
  final ProfileSource source;

  @override
  Future<Result<ProfilNasabah>> getProfil() => guardCall(source.getProfil);

  @override
  Future<Result<ProfilNasabah>> simpanProfil(DataPribadi data) => guardCall(() => source.simpanProfil(data));

  @override
  Future<Result<void>> gantiPassword({required String lama, required String baru, required String ulangi}) =>
      guardCall(() => source.gantiPassword(lama: lama, baru: baru, ulangi: ulangi));

  @override
  Future<Result<String>> gantiNoHp({
    required String password,
    required String noHp,
    required String ulangi,
  }) => guardCall(() => source.gantiNoHp(password: password, noHp: noHp, ulangi: ulangi));

  @override
  Future<Result<String?>> hapusAkun({required String password}) async {
    final result = await guardCall(() => source.hapusAkun(password: password));
    return switch (result) {
      // Server versi lama belum punya endpoint ini.
      Err(:final failure) when failure.type == FailureType.notFound => const Err(
        Failure(
          FailureType.notFound,
          'Penghapusan akun dari aplikasi belum tersedia di server. Hubungi teller Bank Mini.',
        ),
      ),
      _ => result,
    };
  }
}
