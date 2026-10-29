import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/features/notifications/data/notifications_repository_impl.dart';
import 'package:bank_provita/features/notifications/data/sources/notifications_mock_source.dart';
import 'package:bank_provita/features/notifications/data/sources/notifications_remote_source.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';
import 'package:bank_provita/features/notifications/domain/notifications_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_providers.g.dart';

@Riverpod(keepAlive: true)
NotificationsRepository notificationsRepository(Ref ref) => NotificationsRepositoryImpl(
  ref.watch(envProvider).useMock
      ? NotificationsMockSource(ref.watch(mockServerProvider))
      : NotificationsRemoteSource(ref.watch(dioProvider)),
);

/// Daftar notifikasi dengan pembaruan optimistis.
@Riverpod(keepAlive: true)
class NotificationList extends _$NotificationList {
  @override
  Future<List<Notifikasi>> build() async {
    ref.watch(dataRevisionProvider);
    if (ref.watch(sessionProvider.select((s) => s?.nasabah.id)) == null) return const [];
    return (await ref.watch(notificationsRepositoryProvider).getAll()).getOrThrow();
  }

  NotificationsRepository get _repo => ref.read(notificationsRepositoryProvider);

  void _set(List<Notifikasi> Function(List<Notifikasi>) change) {
    final current = state.value;
    if (current != null) state = AsyncData(change(current));
  }

  Future<void> markRead(String id, {bool read = true}) async {
    _set(
      (l) => [
        for (final n in l)
          if (n.id == id) n.copyWith(dibaca: read) else n,
      ],
    );
    await _repo.markRead(id, read: read);
  }

  Future<void> markAllRead() async {
    _set((l) => [for (final n in l) n.copyWith(dibaca: true)]);
    await _repo.markAllRead();
  }

  Future<void> delete(String id) async {
    _set((l) => l.where((n) => n.id != id).toList());
    await _repo.delete(id);
  }
}

@Riverpod(keepAlive: true)
int unreadNotificationTotal(Ref ref) =>
    ref.watch(notificationListProvider).value?.where((n) => !n.dibaca).length ?? 0;
