import 'package:bank_provita/features/security/domain/entities/security_overview.dart';

abstract interface class SecuritySource {
  Future<SecurityOverview> getOverview();
  Future<void> verifyPin(String pin);
  Future<void> changePin({required String oldPin, required String newPin});
  Future<void> setLimit(int nominal);
  Future<void> revokeDevice(String id);
  Future<void> revokeOtherDevices();
}
