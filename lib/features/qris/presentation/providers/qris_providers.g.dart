// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qris_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(qrisRepository)
final qrisRepositoryProvider = QrisRepositoryProvider._();

final class QrisRepositoryProvider extends $FunctionalProvider<QrisRepository, QrisRepository, QrisRepository>
    with $Provider<QrisRepository> {
  QrisRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'qrisRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$qrisRepositoryHash();

  @$internal
  @override
  $ProviderElement<QrisRepository> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  QrisRepository create(Ref ref) {
    return qrisRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QrisRepository value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<QrisRepository>(value));
  }
}

String _$qrisRepositoryHash() => r'af3af9ccdbcd107cb2a1801d6d1e10a5ebfb09d3';

@ProviderFor(qrisSamples)
final qrisSamplesProvider = QrisSamplesProvider._();

final class QrisSamplesProvider
    extends $FunctionalProvider<AsyncValue<List<SampleQr>>, List<SampleQr>, FutureOr<List<SampleQr>>>
    with $FutureModifier<List<SampleQr>>, $FutureProvider<List<SampleQr>> {
  QrisSamplesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'qrisSamplesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$qrisSamplesHash();

  @$internal
  @override
  $FutureProviderElement<List<SampleQr>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<SampleQr>> create(Ref ref) {
    return qrisSamples(ref);
  }
}

String _$qrisSamplesHash() => r'7ac0950397954d604a51354365dff03af543d1c5';

/// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.

@ProviderFor(QrisPayment)
final qrisPaymentProvider = QrisPaymentFamily._();

/// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.
final class QrisPaymentProvider extends $NotifierProvider<QrisPayment, QrisPayState> {
  /// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.
  QrisPaymentProvider._({required QrisPaymentFamily super.from, required ScanValid super.argument})
    : super(
        retry: null,
        name: r'qrisPaymentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$qrisPaymentHash();

  @override
  String toString() {
    return r'qrisPaymentProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  QrisPayment create() => QrisPayment();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QrisPayState value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<QrisPayState>(value));
  }

  @override
  bool operator ==(Object other) {
    return other is QrisPaymentProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$qrisPaymentHash() => r'bcdbef79a01876c8c82e432f44643955e33e8c62';

/// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.

final class QrisPaymentFamily extends $Family
    with $ClassFamilyOverride<QrisPayment, QrisPayState, QrisPayState, QrisPayState, ScanValid> {
  QrisPaymentFamily._()
    : super(
        retry: null,
        name: r'qrisPaymentProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.

  QrisPaymentProvider call(ScanValid scan) => QrisPaymentProvider._(argument: scan, from: this);

  @override
  String toString() => r'qrisPaymentProvider';
}

/// Alur bayar 4 langkah: Nominal → Review → PIN → Struk.

abstract class _$QrisPayment extends $Notifier<QrisPayState> {
  late final _$args = ref.$arg as ScanValid;
  ScanValid get scan => _$args;

  QrisPayState build(ScanValid scan);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<QrisPayState, QrisPayState>;
    final element =
        ref.element
            as $ClassProviderElement<AnyNotifier<QrisPayState, QrisPayState>, QrisPayState, Object?, Object?>;
    return element.handleCreate(ref, () => build(_$args));
  }
}
