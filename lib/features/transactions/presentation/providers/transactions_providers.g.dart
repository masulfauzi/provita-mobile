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

/// Rekening aktif di layar riwayat.

@ProviderFor(activeRekening)
final activeRekeningProvider = ActiveRekeningProvider._();

/// Rekening aktif di layar riwayat.

final class ActiveRekeningProvider
    extends $FunctionalProvider<AsyncValue<Rekening?>, Rekening?, FutureOr<Rekening?>>
    with $FutureModifier<Rekening?>, $FutureProvider<Rekening?> {
  /// Rekening aktif di layar riwayat.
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

String _$activeRekeningHash() => r'8b6b0389fe49a5b470261fb593fac3ad744f249a';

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

String _$mutasiFilterControllerHash() => r'1ff57d73ea816b66aec89e63fe2defc095489a96';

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

/// Daftar mutasi berhalaman (infinite scroll).

@ProviderFor(MutasiList)
final mutasiListProvider = MutasiListProvider._();

/// Daftar mutasi berhalaman (infinite scroll).
final class MutasiListProvider extends $AsyncNotifierProvider<MutasiList, MutasiListState> {
  /// Daftar mutasi berhalaman (infinite scroll).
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

String _$mutasiListHash() => r'22cfed598587d5315396d5e53e43c27a45cbfa4d';

/// Daftar mutasi berhalaman (infinite scroll).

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

@ProviderFor(ringkasanArusKas)
final ringkasanArusKasProvider = RingkasanArusKasProvider._();

final class RingkasanArusKasProvider
    extends $FunctionalProvider<AsyncValue<RingkasanArusKas>, RingkasanArusKas, FutureOr<RingkasanArusKas>>
    with $FutureModifier<RingkasanArusKas>, $FutureProvider<RingkasanArusKas> {
  RingkasanArusKasProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ringkasanArusKasProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ringkasanArusKasHash();

  @$internal
  @override
  $FutureProviderElement<RingkasanArusKas> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<RingkasanArusKas> create(Ref ref) {
    return ringkasanArusKas(ref);
  }
}

String _$ringkasanArusKasHash() => r'560402fa8d7a12aa8b1bfd3b7611afdf7831fd91';
