import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/notifications/data/sources/notifications_source.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';
import 'package:bank_provita/features/notifications/domain/notifications_repository.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  NotificationsRepositoryImpl(this.source);
  final NotificationsSource source;

  @override
  Future<Result<List<Notifikasi>>> getAll() => guardCall(source.getAll);

  @override
  Future<Result<void>> markRead(String id, {bool read = true}) =>
      guardCall(() => source.markRead(id, read: read));

  @override
  Future<Result<void>> markAllRead() => guardCall(source.markAllRead);

  @override
  Future<Result<void>> delete(String id) => guardCall(() => source.delete(id));
}
