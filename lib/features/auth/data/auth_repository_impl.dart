import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:bank_provita/features/auth/domain/auth_repository.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.source);
  final AuthSource source;

  @override
  Future<Result<Session>> login({required String noHp, required String password}) =>
      guardCall(() => source.login(noHp: noHp, password: password));

  @override
  Future<Result<HasilCekAktivasi>> cekAktivasi({
    required String identitas,
    required String noRekening,
    String? kodeAktivasi,
  }) => guardCall(
    () => source.cekAktivasi(identitas: identitas, noRekening: noRekening, kodeAktivasi: kodeAktivasi),
  );

  @override
  Future<Result<String>> aktivasi({required String token, required AktivasiInput input}) =>
      guardCall(() => source.aktivasi(token: token, input: input));
}
