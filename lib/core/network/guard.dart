import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/result/result.dart';

/// Menjalankan pemanggilan sumber data dan membungkus hasilnya ke [Result],
/// memetakan semua error (Dio, Failure mock, lainnya) ke [Failure].
Future<Result<T>> guardCall<T>(Future<T> Function() body) async {
  try {
    return Success(await body());
  } on Object catch (e) {
    return Err(mapDioError(e));
  }
}
