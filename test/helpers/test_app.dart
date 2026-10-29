import 'package:bank_provita/app/bootstrap.dart';
import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/security/biometric_service.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:shared_preferences/shared_preferences.dart';

const testEnv = Env(
  flavor: 'dev',
  appName: 'Provita TEST',
  apiBaseUrl: 'http://localhost/api/v1',
  dataSource: DataSource.mock,
  enableDevPanel: false,
);

class FakeBiometric implements BiometricService {
  FakeBiometric({this.available = false, this.result = true});
  bool available;
  bool result;

  @override
  Future<bool> authenticate(String reason) async => result;

  @override
  Future<bool> isAvailable() async => available;
}

/// MockServer tanpa delay agar test cepat & deterministik.
MockServer instantMockServer() =>
    MockServer(bundle: rootBundle, minDelay: Duration.zero, maxDelay: Duration.zero);

const siswa = Nasabah(
  id: 'nsb-004821',
  nama: 'Ahmad Faiz Pratama',
  peran: Peran.siswa,
  nomorNasabah: 'NSB-004821',
  nomorInduk: '0075849201',
  kelas: 'X RPL 1',
);

/// Override standar untuk widget test.
Future<List<Override>> testOverrides({
  Env env = testEnv,
  MockServer? server,
  BiometricService? biometric,
  Map<String, Object> prefs = const {'onboarding_done': true},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return [
    ...appOverrides(env: env, prefs: sp),
    mockServerProvider.overrideWithValue(server ?? instantMockServer()),
    keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore()),
    biometricServiceProvider.overrideWithValue(biometric ?? FakeBiometric()),
  ];
}

/// Membungkus halaman dengan MaterialApp bertema Provita.
Widget wrapPage(Widget page, {required List<Override> overrides, ProviderContainer? container}) {
  final app = MaterialApp(
    theme: AppTheme.light(),
    locale: const Locale('id', 'ID'),
    supportedLocales: const [Locale('id', 'ID')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    home: page,
  );
  if (container != null) return UncontrolledProviderScope(container: container, child: app);
  return ProviderScope(overrides: overrides, retry: (_, _) => null, child: app);
}

/// Container dengan sesi siswa yang sudah login.
Future<ProviderContainer> loggedInContainer({MockServer? server}) async {
  final container = ProviderContainer(
    overrides: await testOverrides(server: server),
    retry: (_, _) => null,
  );
  await container.read(sessionProvider.notifier).start(const Session(token: 'test', nasabah: siswa));
  return container;
}
