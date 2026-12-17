import 'dart:io';
import 'dart:ui' as ui;

import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/bootstrap.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../test/helpers/test_app.dart';

/// Alur utama end-to-end dengan data mock:
/// onboarding → aktivasi → login → beranda → mutasi → rincian → profil → keamanan → logout.
///
/// Jalankan:  `flutter test integration_test --flavor dev -d SIMULATOR_ID`
/// Screenshot tiap layar disimpan di folder tmp aplikasi (`screens/`); di
/// simulator iOS: `xcrun simctl get_app_container booted <bundle id> data`.
///
/// Emulator Android tanpa GPU bisa mati saat layar ditangkap; tambahkan
/// `--dart-define=TANPA_SCREENSHOT=true` untuk melewatinya.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  /// Menyimpan tampilan Flutter ke `<tmp aplikasi>/screens/<name>.png`.
  /// (Di iOS, `binding.takeScreenshot` kadang menangkap launch screen,
  /// jadi layer render ditangkap langsung.)
  Future<void> shot(WidgetTester tester, String name) async {
    if (const bool.fromEnvironment('TANPA_SCREENSHOT')) return;
    final view = tester.binding.renderViews.first;
    final layer = view.debugLayer;
    if (layer is! OffsetLayer) return;
    final image = await layer.toImage(view.paintBounds, pixelRatio: view.flutterView.devicePixelRatio);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final dir = Directory('${(await getTemporaryDirectory()).path}/screens');
    await dir.create(recursive: true);
    await File('${dir.path}/$name.png').writeAsBytes(bytes!.buffer.asUint8List());
  }

  Future<void> tapKey(WidgetTester tester, String key) async {
    final finder = find.byKey(ValueKey(key));
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> isi(WidgetTester tester, String key, String teks) async {
    final finder = find.byKey(ValueKey(key));
    await tester.ensureVisible(finder);
    await tester.enterText(finder, teks);
    await tester.pump();
  }

  testWidgets('alur utama nasabah siswa', (tester) async {
    await initLocale();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...appOverrides(env: testEnv, prefs: prefs),
          mockServerProvider.overrideWithValue(instantMockServer()),
          keyValueStoreProvider.overrideWithValue(MemoryKeyValueStore()),
        ],
        retry: (_, _) => null,
        child: const BankProvitaApp(),
      ),
    );
    await tester.pumpAndSettle(
      const Duration(milliseconds: 100),
      EnginePhase.sendSemanticsUpdate,
      const Duration(seconds: 10),
    );

    // Onboarding hanya menyebut fitur yang ada.
    expect(find.text('Pantau Tabunganmu'), findsOneWidget);
    expect(find.textContaining('QRIS'), findsNothing);
    await shot(tester, '01_onboarding');
    for (var i = 0; i < 3; i++) {
      await tapKey(tester, 'onboarding-next');
    }

    // Aktivasi mandiri.
    expect(find.text('Masuk ke akun Anda'), findsOneWidget);
    await shot(tester, '02_login');
    await tapKey(tester, 'login-activate');
    await isi(tester, 'activation-identitas', '0090025039');
    await isi(tester, 'activation-rekening', '25102');
    await tapKey(tester, 'activation-check');
    expect(find.text('Ayu Lestari'), findsOneWidget);
    await shot(tester, '03_aktivasi_konfirmasi');
    await tapKey(tester, 'activation-confirm');
    await shot(tester, '04_aktivasi_data');
    const isian = {
      'tempat_lahir': 'Semarang',
      'alamat_jalan': 'Jl. Contoh 1',
      'rt': '3',
      'rw': '5',
      'kelurahan': 'Karangkidul',
      'kecamatan': 'Semarang Tengah',
      'kota': 'Kota Semarang',
      'kode_pos': '50136',
      'wali_nama': 'Slamet Riyadi',
      'wali_hp': '081298765432',
      'no_hp': '081311112222',
      'no_hp_confirmation': '081311112222',
      'password': 'Ayu2026ok',
      'password_confirmation': 'Ayu2026ok',
    };
    for (final e in isian.entries) {
      await isi(tester, 'field-${e.key}', e.value);
    }
    await tapKey(tester, 'field-jenis_kelamin-P');
    await tapKey(tester, 'field-wali_hubungan-ayah');
    await tapKey(tester, 'field-tanggal_lahir');
    await tester.tap(find.text('2010'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1').first);
    await tester.tap(find.text('OKE'));
    await tester.pumpAndSettle();
    await tapKey(tester, 'field-persetujuan');
    await tapKey(tester, 'activation-submit');
    expect(find.textContaining('Aktivasi berhasil'), findsOneWidget);

    // Login dengan No. HP yang sudah terisi.
    await isi(tester, 'login-password', 'Ayu2026ok');
    await tapKey(tester, 'login-submit');

    // Akun yang baru diaktivasi belum punya mutasi: pindah ke akun contoh.
    expect(find.textContaining('Ayu Lestari'), findsWidgets);
    expect(find.text('Belum Ada Transaksi'), findsOneWidget);
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    await tapKey(tester, 'profile-logout');
    await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
    await tester.pumpAndSettle();
    await isi(tester, 'login-no-hp', '081234567801');
    await isi(tester, 'login-password', 'Provita2026');
    await tapKey(tester, 'login-submit');

    // Beranda.
    expect(find.textContaining('Ahmad Faiz Pratama'), findsWidgets);
    expect(find.text('Tabungan Pelajar'), findsWidgets);
    await shot(tester, '05_beranda');

    // Mutasi + rincian.
    await tester.tap(find.text('Mutasi').last);
    await tester.pumpAndSettle();
    expect(find.text('Mutasi Rekening'), findsOneWidget);
    await shot(tester, '06_mutasi');
    await tester.tap(find.byType(TransactionTile).first);
    await tester.pumpAndSettle();
    expect(find.text('Rincian Mutasi'), findsOneWidget);
    await shot(tester, '07_rincian');
    await tester.tap(find.byTooltip('Tutup').first);
    await tester.pumpAndSettle();

    // Profil dan keamanan.
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Rekening Saya'), findsOneWidget);
    await shot(tester, '08_profil');
    await tester.tap(find.text('Keamanan Akun'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('security-biometric')), findsOneWidget);
    expect(find.textContaining('PIN'), findsNothing);
    await shot(tester, '09_keamanan');
  });
}
