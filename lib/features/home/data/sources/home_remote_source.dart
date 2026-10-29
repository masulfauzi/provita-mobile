import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/home/data/sources/home_source.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';
import 'package:dio/dio.dart';

class HomeRemoteSource implements HomeSource {
  HomeRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<List<Pengumuman>> getPengumuman() async {
    final res = await dio.get<dynamic>('/pengumuman');
    return unwrapData<List<dynamic>>(res).map((e) => Pengumuman.fromJson(e as Map<String, dynamic>)).toList();
  }
}
