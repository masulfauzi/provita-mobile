/// Antarmuka push notification. FCM dipasang saat produksi
/// (`firebase_messaging`); template memakai [NoopPushService].
abstract interface class PushService {
  Future<void> init();
  Future<String?> getToken();
  Stream<Map<String, dynamic>> get onMessage;
}

class NoopPushService implements PushService {
  const new();

  @override
  Future<void> init() async {}

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<Map<String, dynamic>> get onMessage => const Stream.empty();
}
