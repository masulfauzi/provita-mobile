import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/notifications/data/sources/notifications_source.dart';
import 'package:bank_provita/features/notifications/domain/entities/notifikasi.dart';
import 'package:dio/dio.dart';

class NotificationsRemoteSource implements NotificationsSource {
  NotificationsRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<List<Notifikasi>> getAll() async {
    final res = await dio.get<dynamic>('/notifikasi');
    return unwrapData<List<dynamic>>(res).map((e) => Notifikasi.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> markRead(String id, {required bool read}) =>
      dio.patch<void>('/notifikasi/$id/dibaca', data: {'dibaca': read});

  @override
  Future<void> markAllRead() => dio.patch<void>('/notifikasi/dibaca-semua');

  @override
  Future<void> delete(String id) => dio.delete<void>('/notifikasi/$id');
}
