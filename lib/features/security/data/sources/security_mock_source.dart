import 'package:bank_provita/core/mock/mock_pin_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/features/security/data/sources/security_source.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';

/// Data keamanan tiruan (limit harian & perangkat belum ada di backend).
class SecurityMockSource implements SecuritySource {
  SecurityMockSource(this.server, {required this.currentUserId}) : pins = MockPinStore(server);

  final MockServer server;
  final MockPinStore pins;
  final String? Function() currentUserId;

  static const _key = 'security.overview';

  String get _userId => currentUserId() ?? (throw const Failure.unauthorized());

  Future<SecurityOverview> _overview() async {
    final key = '$_key.$_userId';
    final existing = server.state<SecurityOverview?>(key, () => null);
    if (existing != null) return existing;
    final limit = await server.loadMap('security/limit.json');
    final devices = await server.loadMap('security/perangkat.json');
    final now = server.now();
    final overview = SecurityOverview(
      limitHarian: limit['limit'] as int,
      terpakaiHariIni: limit['terpakai_hari_ini'] as int,
      pilihanLimit: (limit['pilihan'] as List)
          .map((e) => PilihanLimit.fromJson(e as Map<String, dynamic>))
          .toList(),
      perangkat: ((devices[_userId] as List?) ?? const []).map((e) {
        final m = e as Map<String, dynamic>;
        return Perangkat.fromJson({
          ...m,
          'terakhir_aktif': now
              .subtract(Duration(minutes: m['terakhir_aktif_menit'] as int))
              .toIso8601String(),
        });
      }).toList(),
      pinTerakhirDiubahHari: limit['pin_terakhir_diubah_hari'] as int,
      biometrikMaksTanpaPin: limit['biometrik_maks_tanpa_pin'] as int,
    );
    server.setState(key, overview);
    return overview;
  }

  void _save(SecurityOverview o) => server.setState('$_key.$_userId', o);

  @override
  Future<SecurityOverview> getOverview() => server.request(_overview);

  @override
  Future<void> verifyPin(String pin) => server.request(() async {
    if (!await pins.verify(_userId, pin)) throw const Failure.wrongPin();
  });

  @override
  Future<void> changePin({required String oldPin, required String newPin}) => server.request(() async {
    if (!await pins.verify(_userId, oldPin)) throw const Failure.wrongPin();
    await pins.update(_userId, newPin);
    _save((await _overview()).copyWith(pinTerakhirDiubahHari: 0));
  });

  @override
  Future<void> setLimit(int nominal) =>
      server.request(() async => _save((await _overview()).copyWith(limitHarian: nominal)));

  @override
  Future<void> revokeDevice(String id) => server.request(() async {
    final o = await _overview();
    _save(o.copyWith(perangkat: o.perangkat.where((d) => d.id != id).toList()));
  });

  @override
  Future<void> revokeOtherDevices() => server.request(() async {
    final o = await _overview();
    _save(o.copyWith(perangkat: o.perangkat.where((d) => d.perangkatIni).toList()));
  });
}
