// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(securityRepository)
final securityRepositoryProvider = SecurityRepositoryProvider._();

final class SecurityRepositoryProvider
    extends $FunctionalProvider<SecurityRepository, SecurityRepository, SecurityRepository>
    with $Provider<SecurityRepository> {
  SecurityRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'securityRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$securityRepositoryHash();

  @$internal
  @override
  $ProviderElement<SecurityRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  SecurityRepository create(Ref ref) {
    return securityRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecurityRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<SecurityRepository>(value));
  }
}

String _$securityRepositoryHash() => r'825fafa0d3737b5d51b62f85b0d7f9f377b021d5';

@ProviderFor(SecurityOverviewController)
final securityOverviewControllerProvider = SecurityOverviewControllerProvider._();

final class SecurityOverviewControllerProvider
    extends $AsyncNotifierProvider<SecurityOverviewController, SecurityOverview> {
  SecurityOverviewControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'securityOverviewControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$securityOverviewControllerHash();

  @$internal
  @override
  SecurityOverviewController create() => SecurityOverviewController();
}

String _$securityOverviewControllerHash() => r'3f3bcc348123e77db3f14df3eabe868b7b8451b9';

abstract class _$SecurityOverviewController extends $AsyncNotifier<SecurityOverview> {
  FutureOr<SecurityOverview> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<SecurityOverview>, SecurityOverview>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<SecurityOverview>, SecurityOverview>,
              AsyncValue<SecurityOverview>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Kunci biometrik untuk nasabah yang sedang login (disimpan di preferences).

@ProviderFor(BiometricSetting)
final biometricSettingProvider = BiometricSettingProvider._();

/// Kunci biometrik untuk nasabah yang sedang login (disimpan di preferences).
final class BiometricSettingProvider extends $NotifierProvider<BiometricSetting, bool> {
  /// Kunci biometrik untuk nasabah yang sedang login (disimpan di preferences).
  BiometricSettingProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'biometricSettingProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$biometricSettingHash();

  @$internal
  @override
  BiometricSetting create() => BiometricSetting();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<bool>(value));
  }
}

String _$biometricSettingHash() => r'566e6e085e0e38089935cd07fb2bbbe05cc24a00';

/// Kunci biometrik untuk nasabah yang sedang login (disimpan di preferences).

abstract class _$BiometricSetting extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element = ref.element as $ClassProviderElement<AnyNotifier<bool, bool>, bool, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

/// Ubah PIN 3 langkah: PIN lama → PIN baru → konfirmasi.

@ProviderFor(ChangePinController)
final changePinControllerProvider = ChangePinControllerProvider._();

/// Ubah PIN 3 langkah: PIN lama → PIN baru → konfirmasi.
final class ChangePinControllerProvider extends $NotifierProvider<ChangePinController, ChangePinState> {
  /// Ubah PIN 3 langkah: PIN lama → PIN baru → konfirmasi.
  ChangePinControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'changePinControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$changePinControllerHash();

  @$internal
  @override
  ChangePinController create() => ChangePinController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ChangePinState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ChangePinState>(value));
  }
}

String _$changePinControllerHash() => r'fb1a5bc87e13aed0e71b354c9ba5dd0282f6f824';

/// Ubah PIN 3 langkah: PIN lama → PIN baru → konfirmasi.

abstract class _$ChangePinController extends $Notifier<ChangePinState> {
  ChangePinState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ChangePinState, ChangePinState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ChangePinState, ChangePinState>,
              ChangePinState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
