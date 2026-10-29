// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qr_receive_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Pilihan rekening penerima & nominal tetap.

@ProviderFor(ReceiveSettingsController)
final receiveSettingsControllerProvider = ReceiveSettingsControllerProvider._();

/// Pilihan rekening penerima & nominal tetap.
final class ReceiveSettingsControllerProvider
    extends $NotifierProvider<ReceiveSettingsController, ReceiveSettings> {
  /// Pilihan rekening penerima & nominal tetap.
  ReceiveSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'receiveSettingsControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$receiveSettingsControllerHash();

  @$internal
  @override
  ReceiveSettingsController create() => ReceiveSettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReceiveSettings value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ReceiveSettings>(value));
  }
}

String _$receiveSettingsControllerHash() => r'9e31e351c89567a2c706a4a8b5a448d2470c000e';

/// Pilihan rekening penerima & nominal tetap.

abstract class _$ReceiveSettingsController extends $Notifier<ReceiveSettings> {
  ReceiveSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ReceiveSettings, ReceiveSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ReceiveSettings, ReceiveSettings>,
              ReceiveSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
