// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(authSource)
final authSourceProvider = AuthSourceProvider._();

final class AuthSourceProvider extends $FunctionalProvider<AuthSource, AuthSource, AuthSource>
    with $Provider<AuthSource> {
  AuthSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authSourceHash();

  @$internal
  @override
  $ProviderElement<AuthSource> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AuthSource create(Ref ref) {
    return authSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthSource value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AuthSource>(value));
  }
}

String _$authSourceHash() => r'792d56b2757f9528e814bea30ea8970c718a6c31';

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<AuthRepository>(value));
  }
}

String _$authRepositoryHash() => r'ae749346e78e73a9ecdf9406c5dae39dd0e8d597';
