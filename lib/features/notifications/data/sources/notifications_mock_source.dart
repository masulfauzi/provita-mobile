import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/features/notifications/data/sources/notifications_source.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';

/// Notifikasi dari `assets/mock/notifications/notifikasi.json`; status dibaca
/// dan hapus disimpan in-memory di [MockServer].
class NotificationsMockSource implements NotificationsSource {
  NotificationsMockSource(this.server);
  final MockServer server;

  static const _key = 'notifications.items';

  Future<List<Notifikasi>> _items() async {
    final existing = server.state<List<Notifikasi>?>(_key, () => null);
    if (existing != null) return existing;
    final now = server.now();
    final list = (await server.loadList('notifications/notifikasi.json')).map((e) {
      final waktu = now.subtract(Duration(minutes: e['menit_lalu'] as int));
      return Notifikasi.fromJson({...e, 'waktu': waktu.toIso8601String()});
    }).toList()..sort((a, b) => b.waktu.compareTo(a.waktu));
    server.setState(_key, list);
    return list;
  }

  Future<void> _update(String id, Notifikasi Function(Notifikasi) change) async {
    final list = await _items();
    final i = list.indexWhere((n) => n.id == id);
    if (i >= 0) list[i] = change(list[i]);
  }

  @override
  Future<List<Notifikasi>> getAll() => server.request(() async {
    if (server.isEmptyScenario) return <Notifikasi>[];
    return List.of(await _items());
  });

  @override
  Future<void> markRead(String id, {required bool read}) =>
      server.request(() => _update(id, (n) => n.copyWith(dibaca: read)));

  @override
  Future<void> markAllRead() => server.request(() async {
    final list = await _items();
    for (var i = 0; i < list.length; i++) {
      list[i] = list[i].copyWith(dibaca: true);
    }
  });

  @override
  Future<void> delete(String id) =>
      server.request(() async => (await _items()).removeWhere((n) => n.id == id));
}
