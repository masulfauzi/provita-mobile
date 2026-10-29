import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';

abstract interface class NotificationsRepository {
  Future<Result<List<Notifikasi>>> getAll();
  Future<Result<void>> markRead(String id, {bool read = true});
  Future<Result<void>> markAllRead();
  Future<Result<void>> delete(String id);
}
