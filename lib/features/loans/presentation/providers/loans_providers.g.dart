// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loans_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(loansRepository)
final loansRepositoryProvider = LoansRepositoryProvider._();

final class LoansRepositoryProvider
    extends $FunctionalProvider<LoansRepository, LoansRepository, LoansRepository>
    with $Provider<LoansRepository> {
  LoansRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loansRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loansRepositoryHash();

  @$internal
  @override
  $ProviderElement<LoansRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  LoansRepository create(Ref ref) {
    return loansRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoansRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LoansRepository>(value));
  }
}

String _$loansRepositoryHash() => r'686cac589b31a07542ba55546b8524e2fc91ea7d';

@ProviderFor(loanSettings)
final loanSettingsProvider = LoanSettingsProvider._();

final class LoanSettingsProvider
    extends $FunctionalProvider<AsyncValue<LoanSettings>, LoanSettings, FutureOr<LoanSettings>>
    with $FutureModifier<LoanSettings>, $FutureProvider<LoanSettings> {
  LoanSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loanSettingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loanSettingsHash();

  @$internal
  @override
  $FutureProviderElement<LoanSettings> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<LoanSettings> create(Ref ref) {
    return loanSettings(ref);
  }
}

String _$loanSettingsHash() => r'2d40d96c4605119271b7877196bf24216c1600b3';

/// "Beri Tahu Saya saat Rilis" (disimpan lokal).

@ProviderFor(LoansNotify)
final loansNotifyProvider = LoansNotifyProvider._();

/// "Beri Tahu Saya saat Rilis" (disimpan lokal).
final class LoansNotifyProvider extends $NotifierProvider<LoansNotify, bool> {
  /// "Beri Tahu Saya saat Rilis" (disimpan lokal).
  LoansNotifyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loansNotifyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loansNotifyHash();

  @$internal
  @override
  LoansNotify create() => LoansNotify();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<bool>(value));
  }
}

String _$loansNotifyHash() => r'a8acf759c13d8095e1b9eb46c9e53ebf699c281f';

/// "Beri Tahu Saya saat Rilis" (disimpan lokal).

abstract class _$LoansNotify extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element = ref.element as $ClassProviderElement<AnyNotifier<bool, bool>, bool, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
