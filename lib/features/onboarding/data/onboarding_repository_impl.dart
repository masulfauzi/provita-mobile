import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/features/onboarding/domain/onboarding_repository.dart';

/// Disimpan lokal di preferences; tidak ada sumber remote.
class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._prefs);
  final Preferences _prefs;

  @override
  bool get isDone => _prefs.onboardingDone;

  @override
  Future<void> complete() => _prefs.setOnboardingDone();
}
