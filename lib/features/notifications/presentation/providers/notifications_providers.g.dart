// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(notificationsRepository)
final notificationsRepositoryProvider = NotificationsRepositoryProvider._();

final class NotificationsRepositoryProvider
    extends $FunctionalProvider<NotificationsRepository, NotificationsRepository, NotificationsRepository>
    with $Provider<NotificationsRepository> {
  NotificationsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationsRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NotificationsRepository create(Ref ref) {
    return notificationsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationsRepository>(value),
    );
  }
}

String _$notificationsRepositoryHash() => r'5049350bf7ae3a8730fcb7b022133b429f7c1872';

/// Daftar notifikasi dengan pembaruan optimistis.

@ProviderFor(NotificationList)
final notificationListProvider = NotificationListProvider._();

/// Daftar notifikasi dengan pembaruan optimistis.
final class NotificationListProvider extends $AsyncNotifierProvider<NotificationList, List<Notifikasi>> {
  /// Daftar notifikasi dengan pembaruan optimistis.
  NotificationListProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationListProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationListHash();

  @$internal
  @override
  NotificationList create() => NotificationList();
}

String _$notificationListHash() => r'8b227ad3f5e1cb6495c8cb4a8a5e7aa4571482fa';

/// Daftar notifikasi dengan pembaruan optimistis.

abstract class _$NotificationList extends $AsyncNotifier<List<Notifikasi>> {
  FutureOr<List<Notifikasi>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notifikasi>>, List<Notifikasi>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notifikasi>>, List<Notifikasi>>,
              AsyncValue<List<Notifikasi>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(unreadNotificationTotal)
final unreadNotificationTotalProvider = UnreadNotificationTotalProvider._();

final class UnreadNotificationTotalProvider extends $FunctionalProvider<int, int, int> with $Provider<int> {
  UnreadNotificationTotalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNotificationTotalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNotificationTotalHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) => $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNotificationTotal(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(origin: this, providerOverride: $SyncValueProvider<int>(value));
  }
}

String _$unreadNotificationTotalHash() => r'93db4ef6135b9bb0e33e8203f131d91aabc0370f';
