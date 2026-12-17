import 'package:bank_provita/core/entities/data_pribadi.dart';

abstract interface class ProfileSource {
  Future<ProfilNasabah> getProfil();
  Future<ProfilNasabah> simpanProfil(DataPribadi data);
  Future<void> gantiPassword({required String lama, required String baru, required String ulangi});
  Future<String> gantiNoHp({required String password, required String noHp, required String ulangi});

  /// Pesan server untuk nasabah; `null` bila server tidak mengirimnya.
  Future<String?> hapusAkun({required String password});
}
