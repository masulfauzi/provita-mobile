import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';

abstract interface class NotificationsSource {
  Future<List<Notifikasi>> getAll();
  Future<void> markRead(String id, {required bool read});
  Future<void> markAllRead();
  Future<void> delete(String id);
}
