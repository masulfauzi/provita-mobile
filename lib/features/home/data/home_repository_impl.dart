import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/home/data/sources/home_source.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';
import 'package:bank_provita/features/home/domain/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this.source);
  final HomeSource source;

  @override
  Future<Result<List<Pengumuman>>> getPengumuman() => guardCall(source.getPengumuman);
}
