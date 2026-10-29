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

String _$authSourceHash() => r'0cc9a0ebbc55372f808e027eccff2f5fd1a54de1';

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

String _$authRepositoryHash() => r'55905a0e6f837ba115812a894afbac53728b8ea7';
