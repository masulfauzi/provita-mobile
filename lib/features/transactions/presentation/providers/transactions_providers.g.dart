// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Rekening yang dipilih pengguna (`null` = rekening utama).

@ProviderFor(SelectedRekeningId)
final selectedRekeningIdProvider = SelectedRekeningIdProvider._();

/// Rekening yang dipilih pengguna (`null` = rekening utama).
final class SelectedRekeningIdProvider extends $NotifierProvider<SelectedRekeningId, String?> {
  /// Rekening yang dipilih pengguna (`null` = rekening utama).
  SelectedRekeningIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedRekeningIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedRekeningIdHash();

  @$internal
  @override
  SelectedRekeningId create() => SelectedRekeningId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<String?>(value));
  }
}

String _$selectedRekeningIdHash() => r'0bbf15e4332bba834e8fefc29063be08bb75cae7';

/// Rekening yang dipilih pengguna (`null` = rekening utama).

abstract class _$SelectedRekeningId extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element as $ClassProviderElement<AnyNotifier<String?, String?>, String?, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

/// Rekening aktif di layar mutasi.

@ProviderFor(activeRekening)
final activeRekeningProvider = ActiveRekeningProvider._();

/// Rekening aktif di layar mutasi.

final class ActiveRekeningProvider
    extends $FunctionalProvider<AsyncValue<Rekening?>, Rekening?, FutureOr<Rekening?>>
    with $FutureModifier<Rekening?>, $FutureProvider<Rekening?> {
  /// Rekening aktif di layar mutasi.
  ActiveRekeningProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'activeRekeningProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$activeRekeningHash();

  @$internal
  @override
  $FutureProviderElement<Rekening?> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Rekening?> create(Ref ref) {
    return activeRekening(ref);
  }
}

String _$activeRekeningHash() => r'0d1da0365800ec302d097ec912a59f687387668d';

@ProviderFor(MutasiFilterController)
final mutasiFilterControllerProvider = MutasiFilterControllerProvider._();

final class MutasiFilterControllerProvider extends $NotifierProvider<MutasiFilterController, MutasiFilter> {
  MutasiFilterControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mutasiFilterControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mutasiFilterControllerHash();

  @$internal
  @override
  MutasiFilterController create() => MutasiFilterController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MutasiFilter value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<MutasiFilter>(value));
  }
}

String _$mutasiFilterControllerHash() => r'524592dc082e40043b4b08bd3d1b78ee784e5eb6';

abstract class _$MutasiFilterController extends $Notifier<MutasiFilter> {
  MutasiFilter build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MutasiFilter, MutasiFilter>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<MutasiFilter, MutasiFilter>, MutasiFilter, Object?, Object?>;
    return element.handleCreate(ref, build);
  }
}

/// Daftar mutasi berhalaman (infinite scroll) beserta ringkasan periodenya.

@ProviderFor(MutasiList)
final mutasiListProvider = MutasiListProvider._();

/// Daftar mutasi berhalaman (infinite scroll) beserta ringkasan periodenya.
final class MutasiListProvider extends $AsyncNotifierProvider<MutasiList, MutasiListState> {
  /// Daftar mutasi berhalaman (infinite scroll) beserta ringkasan periodenya.
  MutasiListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mutasiListProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mutasiListHash();

  @$internal
  @override
  MutasiList create() => MutasiList();
}

String _$mutasiListHash() => r'c14f9b25a0497dd349cd3bb03da1e7535b003f65';

/// Daftar mutasi berhalaman (infinite scroll) beserta ringkasan periodenya.

abstract class _$MutasiList extends $AsyncNotifier<MutasiListState> {
  FutureOr<MutasiListState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<MutasiListState>, MutasiListState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MutasiListState>, MutasiListState>,
              AsyncValue<MutasiListState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Ringkasan untuk rekening & periode yang sedang dipilih; `null` selama dimuat.
/// Selama hanya filter yang berubah, nilai lama tetap benar dan tetap tampil.

@ProviderFor(ringkasanMutasi)
final ringkasanMutasiProvider = RingkasanMutasiProvider._();

/// Ringkasan untuk rekening & periode yang sedang dipilih; `null` selama dimuat.
/// Selama hanya filter yang berubah, nilai lama tetap benar dan tetap tampil.

final class RingkasanMutasiProvider
    extends $FunctionalProvider<RingkasanMutasi?, RingkasanMutasi?, RingkasanMutasi?>
    with $Provider<RingkasanMutasi?> {
  /// Ringkasan untuk rekening & periode yang sedang dipilih; `null` selama dimuat.
  /// Selama hanya filter yang berubah, nilai lama tetap benar dan tetap tampil.
  RingkasanMutasiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ringkasanMutasiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ringkasanMutasiHash();

  @$internal
  @override
  $ProviderElement<RingkasanMutasi?> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  RingkasanMutasi? create(Ref ref) {
    return ringkasanMutasi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RingkasanMutasi? value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<RingkasanMutasi?>(value));
  }
}

String _$ringkasanMutasiHash() => r'f0088d05a055673fa53a94d5608504dafee73ef9';
