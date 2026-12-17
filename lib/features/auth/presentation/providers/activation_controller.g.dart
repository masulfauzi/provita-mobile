// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activation_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Aktivasi dua langkah. Token verifikasi hanya hidup di state ini.

@ProviderFor(ActivationController)
final activationControllerProvider = ActivationControllerProvider._();

/// Aktivasi dua langkah. Token verifikasi hanya hidup di state ini.
final class ActivationControllerProvider extends $NotifierProvider<ActivationController, ActivationState> {
  /// Aktivasi dua langkah. Token verifikasi hanya hidup di state ini.
  ActivationControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activationControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activationControllerHash();

  @$internal
  @override
  ActivationController create() => ActivationController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ActivationState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ActivationState>(value));
  }
}

String _$activationControllerHash() => r'0f883d3a98e30f52965ae178ba528bbb389d0582';

/// Aktivasi dua langkah. Token verifikasi hanya hidup di state ini.

abstract class _$ActivationController extends $Notifier<ActivationState> {
  ActivationState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ActivationState, ActivationState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ActivationState, ActivationState>,
              ActivationState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
