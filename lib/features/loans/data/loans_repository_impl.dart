import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/loans/data/sources/loans_source.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';
import 'package:bank_provita/features/loans/domain/loans_repository.dart';

class LoansRepositoryImpl implements LoansRepository {
  LoansRepositoryImpl(this.source);
  final LoansSource source;

  @override
  Future<Result<LoanSettings>> getSettings() => guardCall(source.getSettings);
}
