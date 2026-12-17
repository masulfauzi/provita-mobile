// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LoginPrefillController)
final loginPrefillControllerProvider = LoginPrefillControllerProvider._();

final class LoginPrefillControllerProvider extends $NotifierProvider<LoginPrefillController, LoginPrefill?> {
  LoginPrefillControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginPrefillControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginPrefillControllerHash();

  @$internal
  @override
  LoginPrefillController create() => LoginPrefillController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginPrefill? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LoginPrefill?>(value));
  }
}

String _$loginPrefillControllerHash() => r'd3bc2fbb77db2446c6de12f6d6bc6412bc06e9c3';

abstract class _$LoginPrefillController extends $Notifier<LoginPrefill?> {
  LoginPrefill? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginPrefill?, LoginPrefill?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LoginPrefill?, LoginPrefill?>,
              LoginPrefill?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(LoginController)
final loginControllerProvider = LoginControllerProvider._();

final class LoginControllerProvider extends $NotifierProvider<LoginController, LoginState> {
  LoginControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginControllerHash();

  @$internal
  @override
  LoginController create() => LoginController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<LoginState>(value));
  }
}

String _$loginControllerHash() => r'd66e05d47813af28dece9d2c7312e160c70208c6';

abstract class _$LoginController extends $Notifier<LoginState> {
  LoginState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LoginState, LoginState>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<LoginState, LoginState>, LoginState, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}
