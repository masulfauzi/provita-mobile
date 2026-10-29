import 'package:bank_provita/core/mock/mock_server.dart';

/// PIN nasabah di mode mock (awal dari `assets/mock/auth/users.json`).
/// Dibagi oleh auth (login), qris (otorisasi bayar), dan security (ubah PIN).
class MockPinStore {
  MockPinStore(this.server);
  final MockServer server;

  static const _key = 'auth.pins';

  Future<Map<String, String>> _pins() async {
    final existing = server.state<Map<String, String>?>(_key, () => null);
    if (existing != null) return existing;
    final users = await server.loadList('auth/users.json');
    final pins = {for (final u in users) u['id'] as String: u['pin'] as String};
    server.setState(_key, pins);
    return pins;
  }

  Future<bool> verify(String userId, String pin) async => (await _pins())[userId] == pin;

  Future<void> update(String userId, String pin) async => (await _pins())[userId] = pin;
}
