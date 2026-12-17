// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

final class ProfileRepositoryProvider
    extends $FunctionalProvider<ProfileRepository, ProfileRepository, ProfileRepository>
    with $Provider<ProfileRepository> {
  ProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProfileRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  ProfileRepository create(Ref ref) {
    return profileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<ProfileRepository>(value));
  }
}

String _$profileRepositoryHash() => r'f07410272806e63e04572102154ebc62f14e1bcf';

/// Data pribadi dan riwayat login nasabah yang sedang masuk.

@ProviderFor(profilNasabah)
final profilNasabahProvider = ProfilNasabahProvider._();

/// Data pribadi dan riwayat login nasabah yang sedang masuk.

final class ProfilNasabahProvider
    extends $FunctionalProvider<AsyncValue<ProfilNasabah>, ProfilNasabah, FutureOr<ProfilNasabah>>
    with $FutureModifier<ProfilNasabah>, $FutureProvider<ProfilNasabah> {
  /// Data pribadi dan riwayat login nasabah yang sedang masuk.
  ProfilNasabahProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profilNasabahProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profilNasabahHash();

  @$internal
  @override
  $FutureProviderElement<ProfilNasabah> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<ProfilNasabah> create(Ref ref) {
    return profilNasabah(ref);
  }
}

String _$profilNasabahHash() => r'd814a9a581682fd1f3d65b58e07dffba911a79d8';

/// Versi aplikasi untuk ditampilkan di profil.

@ProviderFor(appVersion)
final appVersionProvider = AppVersionProvider._();

/// Versi aplikasi untuk ditampilkan di profil.

final class AppVersionProvider extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  /// Versi aplikasi untuk ditampilkan di profil.
  AppVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appVersionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appVersionHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) => $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return appVersion(ref);
  }
}

String _$appVersionHash() => r'932ac63565bd3ca1e04c539e2b3a3a1a2a4b5de6';
