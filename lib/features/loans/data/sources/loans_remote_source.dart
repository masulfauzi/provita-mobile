import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/loans/data/sources/loans_source.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';
import 'package:dio/dio.dart';

class LoansRemoteSource implements LoansSource {
  LoansRemoteSource(this.dio);
  final Dio dio;

  @override
  Future<LoanSettings> getSettings() async =>
      LoanSettings.fromJson(unwrapData<Map<String, dynamic>>(await dio.get<dynamic>('/pinjaman/pengaturan')));
}
