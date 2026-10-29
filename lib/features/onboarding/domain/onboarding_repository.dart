/// Status onboarding (hanya tampil sekali per perangkat).
abstract interface class OnboardingRepository {
  bool get isDone;
  Future<void> complete();
}
