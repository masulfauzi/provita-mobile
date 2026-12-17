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
  static const _biometrikUntuk = 'biometrik_untuk';
  static const _terpasang = 'terpasang';
  static const _loansNotify = 'loans_notify';
  static const _balanceHidden = 'balance_hidden';
  static const _mockScenario = 'mock_scenario';

  bool get onboardingDone => _prefs.getBool(_onboardingDone) ?? false;
  Future<void> setOnboardingDone({bool value = true}) => _prefs.setBool(_onboardingDone, value);

  /// ID nasabah yang mengaktifkan buka kunci biometrik; `null` = tidak aktif.
  String? get biometrikUntuk => _prefs.getString(_biometrikUntuk);
  Future<void> setBiometrikUntuk(String? id) =>
      id == null ? _prefs.remove(_biometrikUntuk) : _prefs.setString(_biometrikUntuk, id);

  /// Penanda bahwa aplikasi pernah dijalankan sejak dipasang.
  bool get terpasang => _prefs.getBool(_terpasang) ?? false;
  Future<void> setTerpasang() => _prefs.setBool(_terpasang, true);

  bool get loansNotify => _prefs.getBool(_loansNotify) ?? false;
  Future<void> setLoansNotify({required bool value}) => _prefs.setBool(_loansNotify, value);

  bool get balanceHidden => _prefs.getBool(_balanceHidden) ?? false;
  Future<void> setBalanceHidden({required bool value}) => _prefs.setBool(_balanceHidden, value);

  String? get mockScenario => _prefs.getString(_mockScenario);
  Future<void> setMockScenario(String value) => _prefs.setString(_mockScenario, value);
}
