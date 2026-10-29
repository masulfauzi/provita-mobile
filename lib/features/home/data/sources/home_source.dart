import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';

abstract interface class HomeSource {
  Future<List<Pengumuman>> getPengumuman();
}
