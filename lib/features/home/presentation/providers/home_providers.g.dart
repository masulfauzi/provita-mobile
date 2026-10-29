// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeRepository)
final homeRepositoryProvider = HomeRepositoryProvider._();

final class HomeRepositoryProvider extends $FunctionalProvider<HomeRepository, HomeRepository, HomeRepository>
    with $Provider<HomeRepository> {
  HomeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeRepositoryHash();

  @$internal
  @override
  $ProviderElement<HomeRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  HomeRepository create(Ref ref) {
    return homeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<HomeRepository>(value));
  }
}

String _$homeRepositoryHash() => r'36c6d0090c8f74e99a3fc05d609078f907d548cc';

@ProviderFor(pengumuman)
final pengumumanProvider = PengumumanProvider._();

final class PengumumanProvider
    extends $FunctionalProvider<AsyncValue<List<Pengumuman>>, List<Pengumuman>, FutureOr<List<Pengumuman>>>
    with $FutureModifier<List<Pengumuman>>, $FutureProvider<List<Pengumuman>> {
  PengumumanProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pengumumanProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pengumumanHash();

  @$internal
  @override
  $FutureProviderElement<List<Pengumuman>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<Pengumuman>> create(Ref ref) {
    return pengumuman(ref);
  }
}

String _$pengumumanHash() => r'fac316a06b15ff953d8948bc41dbe395ec5ae37b';
