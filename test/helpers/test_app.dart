import 'package:bank_provita/app/bootstrap.dart';
import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/files/private_files.dart';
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
import 'package:flutter_test/flutter_test.dart';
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

/// Tanpa menyentuh disk; mencatat berapa kali file sementara dibersihkan.
class FakePrivateFiles extends PrivateFiles {
  int dibersihkan = 0;

  @override
  Future<void> clear() async => dibersihkan++;
}

/// MockServer tanpa delay agar test cepat & deterministik.
MockServer instantMockServer() =>
    MockServer(bundle: rootBundle, minDelay: Duration.zero, maxDelay: Duration.zero);

const siswa = Nasabah(
  id: 'nsb-004821',
  nama: 'Ahmad Faiz Pratama',
  namaPanggilan: 'Ahmad',
  jenis: JenisNasabah.siswa,
  nis: '25101',
  noHp: '081234567801',
  kelas: 'X RPL 1',
  nomorRekening: ['25101', '420075849201', '430075849201'],
);

/// Token yang dikenali server tiruan sebagai milik [siswa].
const tokenSiswa = 'mock-nsb-004821-test';

/// Override standar untuk widget test.
Future<List<Override>> testOverrides({
  Env env = testEnv,
  MockServer? server,
  BiometricService? biometric,
  KeyValueStore? store,
  Map<String, Object> prefs = const {'onboarding_done': true, 'terpasang': true},
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final sp = await SharedPreferences.getInstance();
  return [
    ...appOverrides(env: env, prefs: sp),
    mockServerProvider.overrideWithValue(server ?? instantMockServer()),
    keyValueStoreProvider.overrideWithValue(store ?? MemoryKeyValueStore()),
    privateFilesProvider.overrideWithValue(FakePrivateFiles()),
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
Future<ProviderContainer> loggedInContainer({
  Env env = testEnv,
  MockServer? server,
  BiometricService? biometric,
  KeyValueStore? store,
  List<Override> overrides = const [],
}) async {
  final container = ProviderContainer(
    overrides: [
      ...await testOverrides(env: env, server: server, biometric: biometric, store: store),
      ...overrides,
    ],
    retry: (_, _) => null,
  );
  await container.read(sessionProvider.notifier).start(const Session(token: tokenSiswa, nasabah: siswa));
  return container;
}

/// Layar ponsel tinggi agar seluruh formulir bisa dijangkau.
void layarPonsel(WidgetTester tester, {double tinggi = 2532}) {
  tester.view.physicalSize = Size(1170, tinggi);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Teks semua chip terpilih harus terbaca di atas warna pilihannya (WCAG AA 4,5:1).
void periksaKontrasChipTerpilih(WidgetTester tester) {
  final chips = find.byWidgetPredicate((w) => w is RawChip && w.selected);
  expect(chips, findsWidgets);
  for (final e in chips.evaluate()) {
    final teks = tester.widget<RichText>(
      find.descendant(of: find.byElementPredicate((x) => x == e), matching: find.byType(RichText)).last,
    );
    final a = teks.text.style!.color!.computeLuminance();
    final b = ChipTheme.of(e).selectedColor!.computeLuminance();
    final rasio = (a > b ? a + 0.05 : b + 0.05) / (a > b ? b + 0.05 : a + 0.05);
    expect(rasio, greaterThanOrEqualTo(4.5), reason: '"${teks.text.toPlainText()}" sulit dibaca');
  }
}
