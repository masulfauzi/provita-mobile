import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/mock/mock_pin_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';

/// Login tiruan dari `assets/mock/auth/users.json` (PIN contoh: 123456).
class AuthMockSource implements AuthSource {
  AuthMockSource(this.server) : pins = MockPinStore(server);
  final MockServer server;
  final MockPinStore pins;

  Future<Map<String, dynamic>> _findUser(String nomor) async {
    final users = await server.loadList('auth/users.json');
    final rekening = await server.loadMap('accounts/rekening.json');
    for (final u in users) {
      if (u['nomor_induk'] == nomor) return u;
      final accounts = (rekening[u['id']] as List? ?? []).cast<Map<String, dynamic>>();
      if (accounts.any((r) => r['nomor'] == nomor)) return u;
    }
    throw const Failure(FailureType.notFound, 'Nomor tidak terdaftar sebagai nasabah Bank Provita.');
  }

  Session _session(Map<String, dynamic> user) => Session(
    token: server.issueToken(user['id'] as String),
    nasabah: Nasabah.fromJson(Map.of(user)..remove('pin')),
  );

  @override
  Future<Session> login({
    required String nomorInduk,
    required String pin,
    required Peran peran,
  }) => server.request(() async {
    final user = await _findUser(nomorInduk);
    if (user['peran'] != peran.name) {
      throw Failure(
        FailureType.validation,
        'Nomor ini terdaftar sebagai ${peran == Peran.siswa ? 'Guru / Staf' : 'Siswa'}. Ganti pilihan peran.',
      );
    }
    if (!await pins.verify(user['id'] as String, pin)) throw const Failure.wrongPin();
    return _session(user);
  });

  @override
  Future<Session> loginWithBiometric(String nomorInduk) =>
      server.request(() async => _session(await _findUser(nomorInduk)));
}
