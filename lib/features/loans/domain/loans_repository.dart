import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';

abstract interface class LoansRepository {
  Future<Result<LoanSettings>> getSettings();
}
