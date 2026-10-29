import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Di-override di bootstrap dengan instance yang sudah dimuat.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider belum di-override'),
);

final preferencesProvider = Provider<Preferences>((ref) => Preferences(ref.watch(sharedPreferencesProvider)));

/// Preferensi ringan (bukan data sensitif).
class Preferences {
  new(this._prefs);
  final SharedPreferences _prefs;

  static const _onboardingDone = 'onboarding_done';
  static const _biometricEnabled = 'biometric_enabled';
  static const _loansNotify = 'loans_notify';
  static const _balanceHidden = 'balance_hidden';
  static const _mockScenario = 'mock_scenario';

  bool get onboardingDone => _prefs.getBool(_onboardingDone) ?? false;
  Future<void> setOnboardingDone({bool value = true}) => _prefs.setBool(_onboardingDone, value);

  bool get biometricEnabled => _prefs.getBool(_biometricEnabled) ?? false;
  Future<void> setBiometricEnabled({required bool value}) => _prefs.setBool(_biometricEnabled, value);

  bool get loansNotify => _prefs.getBool(_loansNotify) ?? false;
  Future<void> setLoansNotify({required bool value}) => _prefs.setBool(_loansNotify, value);

  bool get balanceHidden => _prefs.getBool(_balanceHidden) ?? false;
  Future<void> setBalanceHidden({required bool value}) => _prefs.setBool(_balanceHidden, value);

  String? get mockScenario => _prefs.getString(_mockScenario);
  Future<void> setMockScenario(String value) => _prefs.setString(_mockScenario, value);
}
