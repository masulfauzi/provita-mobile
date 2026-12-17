import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/auth/data/sources/aktivasi_dto.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';

/// Login & aktivasi tiruan (password contoh: Provita2026).
class AuthMockSource implements AuthSource {
  AuthMockSource(this.server) : store = MockNasabahStore(server);
  final MockServer server;
  final MockNasabahStore store;

  @override
  Future<Session> login({required String noHp, required String password}) =>
      server.request(() async => sessionFromJson(await store.login(noHp, password)));

  @override
  Future<HasilCekAktivasi> cekAktivasi({
    required String identitas,
    required String noRekening,
    String? kodeAktivasi,
  }) => server.request(
    () async => hasilCekFromJson(
      await store.cekAktivasi(identitas, noRekening, kodeAktivasi),
      jamServer: server.now(),
    ),
  );

  @override
  Future<String> aktivasi({required String token, required AktivasiInput input}) =>
      server.request(() => store.aktivasi(input.toJson(token)));
}
