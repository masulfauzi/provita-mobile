import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';

abstract interface class AuthSource {
  Future<Session> login({required String noHp, required String password});
  Future<HasilCekAktivasi> cekAktivasi({
    required String identitas,
    required String noRekening,
    String? kodeAktivasi,
  });
  Future<String> aktivasi({required String token, required AktivasiInput input});
}
