import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/features/onboarding/data/onboarding_repository_impl.dart';
import 'package:bank_provita/features/onboarding/domain/onboarding_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_providers.g.dart';

@Riverpod(keepAlive: true)
OnboardingRepository onboardingRepository(Ref ref) =>
    OnboardingRepositoryImpl(ref.watch(preferencesProvider));

/// `true` bila onboarding sudah pernah diselesaikan.
@Riverpod(keepAlive: true)
class OnboardingDone extends _$OnboardingDone {
  @override
  bool build() => ref.watch(onboardingRepositoryProvider).isDone;

  Future<void> complete() async {
    await ref.read(onboardingRepositoryProvider).complete();
    state = true;
  }
}
