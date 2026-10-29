import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';

/// Data khusus beranda. Rekening & transaksi diambil dari `core/accounts`.
abstract interface class HomeRepository {
  Future<Result<List<Pengumuman>>> getPengumuman();
}
