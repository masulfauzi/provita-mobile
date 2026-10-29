import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';

abstract interface class SecurityRepository {
  Future<Result<SecurityOverview>> getOverview();
  Future<Result<void>> verifyPin(String pin);
  Future<Result<void>> changePin({required String oldPin, required String newPin});
  Future<Result<void>> setLimit(int nominal);
  Future<Result<void>> revokeDevice(String id);
  Future<Result<void>> revokeOtherDevices();
}
