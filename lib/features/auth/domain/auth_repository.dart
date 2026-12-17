import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';

abstract interface class AuthRepository {
  Future<Result<Session>> login({required String noHp, required String password});

  /// Langkah 1: [identitas] = NISN siswa, atau No. nasabah untuk jenis lain.
  /// [kodeAktivasi] dari teller; `null` bila nasabah tidak mengisinya, karena
  /// server yang menentukan wajib tidaknya.
  Future<Result<HasilCekAktivasi>> cekAktivasi({
    required String identitas,
    required String noRekening,
    String? kodeAktivasi,
  });

  /// Langkah 2. Mengembalikan No. HP untuk login; nasabah belum masuk.
  Future<Result<String>> aktivasi({required String token, required AktivasiInput input});
}
