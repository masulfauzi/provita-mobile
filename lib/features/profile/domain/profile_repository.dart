import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/result/result.dart';

abstract interface class ProfileRepository {
  Future<Result<ProfilNasabah>> getProfil();
  Future<Result<ProfilNasabah>> simpanProfil(DataPribadi data);

  /// Perangkat lain dikeluarkan server; perangkat ini tetap masuk.
  Future<Result<void>> gantiPassword({required String lama, required String baru, required String ulangi});

  /// Mengembalikan No. HP baru dalam bentuk baku.
  Future<Result<String>> gantiNoHp({required String password, required String noHp, required String ulangi});

  /// Menghapus akun login saja; rekening dan transaksi tetap disimpan bank.
  Future<Result<void>> hapusAkun({required String password});
}
