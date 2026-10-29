import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/features/security/data/sources/security_source.dart';
import 'package:bank_provita/features/security/domain/entities/security_overview.dart';
import 'package:bank_provita/features/security/domain/security_repository.dart';

class SecurityRepositoryImpl implements SecurityRepository {
  SecurityRepositoryImpl(this.source);
  final SecuritySource source;

  @override
  Future<Result<SecurityOverview>> getOverview() => guardCall(source.getOverview);

  @override
  Future<Result<void>> verifyPin(String pin) => guardCall(() => source.verifyPin(pin));

  @override
  Future<Result<void>> changePin({required String oldPin, required String newPin}) =>
      guardCall(() => source.changePin(oldPin: oldPin, newPin: newPin));

  @override
  Future<Result<void>> setLimit(int nominal) => guardCall(() => source.setLimit(nominal));

  @override
  Future<Result<void>> revokeDevice(String id) => guardCall(() => source.revokeDevice(id));

  @override
  Future<Result<void>> revokeOtherDevices() => guardCall(source.revokeOtherDevices);
}
