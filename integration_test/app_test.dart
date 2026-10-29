import 'dart:io';
import 'dart:ui' as ui;

import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/bootstrap.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../test/helpers/test_app.dart';

/// Alur utama end-to-end dengan data mock:
/// onboarding → login PIN → beranda → riwayat → detail → notifikasi → bayar QRIS.
///
/// Jalankan:  `flutter test integration_test --flavor dev -d SIMULATOR_ID`
/// Screenshot tiap layar disimpan di folder tmp aplikasi (`screens/`); di
/// simulator iOS: `xcrun simctl get_app_container booted <bundle id> data`.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  /// Menyimpan tampilan Flutter ke `<tmp aplikasi>/screens/<name>.png`.
  /// (Di iOS, `binding.takeScreenshot` kadang menangkap launch screen,
  /// jadi layer render ditangkap langsung.)
  Future<void> shot(WidgetTester tester, String name) async {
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

  Future<void> enterPin(WidgetTester tester, String pin) async {
    for (final d in pin.split('')) {
      await tester.tap(find.byKey(ValueKey('key-$d')).last);
      await tester.pump(const Duration(milliseconds: 80));
    }
    await tester.pumpAndSettle();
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

    // Onboarding.
    expect(find.text('Nabung Jadi Lebih Mudah'), findsOneWidget);
    await shot(tester, '01_onboarding');
    for (var i = 0; i < 3; i++) {
      await tapKey(tester, 'onboarding-next');
    }

    // Login.
    expect(find.text('Selamat Datang di Bank Provita'), findsOneWidget);
    await tester.enterText(find.byKey(const ValueKey('login-nomor')), '0075849201');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    await enterPin(tester, '12345');
    await shot(tester, '02_login');
    await enterPin(tester, '6');

    // Beranda.
    expect(find.textContaining('Ahmad Faiz Pratama'), findsWidgets);
    expect(find.text('Tabungan Siswa Utama'), findsWidgets);
    await shot(tester, '03_beranda');

    // Riwayat + detail.
    await tester.tap(find.text('Riwayat'));
    await tester.pumpAndSettle();
    expect(find.text('Riwayat Transaksi'), findsOneWidget);
    await shot(tester, '04_riwayat');
    await tester.tap(find.text('Kantin Bu Sri').first);
    await tester.pumpAndSettle();
    expect(find.text('Bukti Mutasi Transaksi'), findsOneWidget);
    await shot(tester, '05_bukti_mutasi');
    await tester.tap(find.byTooltip('Tutup').first);
    await tester.pumpAndSettle();

    // Notifikasi.
    await tester.tap(find.text('Notifikasi').last);
    await tester.pumpAndSettle();
    expect(find.text('Setoran Rp 250.000 Berhasil'), findsOneWidget);
    await shot(tester, '06_notifikasi');

    // Profil.
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Rekening Saya'), findsOneWidget);
    await shot(tester, '07_profil');

    // QRIS: pakai QR contoh (simulator tidak punya kamera).
    await tester.tap(find.bySemanticsLabel('Scan QRIS'));
    await tester.pumpAndSettle();
    await shot(tester, '08_scan');
    await tapKey(tester, 'scan-sample');
    await tester.tap(find.text('Kantin Bu Sri (statis)'));
    await tester.pumpAndSettle();

    expect(find.text('Bayar QRIS'), findsOneWidget);
    await tester.tap(find.text('Rp 15.000'));
    await tester.pumpAndSettle();
    await shot(tester, '09_qris_nominal');
    await tapKey(tester, 'qris-next');
    await shot(tester, '10_qris_review');
    await tapKey(tester, 'qris-confirm');
    await enterPin(tester, '123456');
    expect(find.text('Pembayaran Sukses!'), findsOneWidget);
    await shot(tester, '11_qris_struk');

    await tapKey(tester, 'qris-done');
    expect(find.text('Layanan Siswa'), findsOneWidget);
  });
}
