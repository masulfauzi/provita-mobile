import 'package:bank_provita/core/security/session_guard.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  late ProviderContainer container;

  setUp(() async => container = await loggedInContainer());
  tearDown(() => container.dispose());

  Future<void> pumpGuard(WidgetTester tester) => tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: const MaterialApp(
        home: SessionGuard(
          child: Scaffold(body: Center(child: Text('Beranda'))),
        ),
      ),
    ),
  );

  testWidgets('auto-logout setelah 5 menit tanpa aktivitas', (tester) async {
    await pumpGuard(tester);
    // Memicu timer karena sesi sudah ada sebelum widget dibangun.
    await tester.tap(find.text('Beranda'));
    await tester.pump(const Duration(minutes: 4, seconds: 59));
    expect(container.read(sessionProvider), isNotNull);

    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    expect(container.read(sessionProvider), isNull);
    expect(container.read(lastLogoutReasonProvider), LogoutReason.timeout);
  });

  testWidgets('sentuhan mengatur ulang hitungan idle', (tester) async {
    await pumpGuard(tester);
    await tester.tap(find.text('Beranda'));
    await tester.pump(const Duration(minutes: 4));
    await tester.tap(find.text('Beranda'));
    await tester.pump(const Duration(minutes: 4));
    expect(container.read(sessionProvider), isNotNull);

    await tester.pump(const Duration(minutes: 1, seconds: 1));
    await tester.pump();
    expect(container.read(sessionProvider), isNull);
  });

  testWidgets('kembali dari background setelah 5 menit langsung logout', (tester) async {
    await pumpGuard(tester);
    await tester.tap(find.text('Beranda'));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump(const Duration(minutes: 6));
    // Timer idle dihentikan saat hidden; sesi masih ada sampai aplikasi tampil lagi.
    expect(container.read(sessionProvider), isNotNull);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(container.read(sessionProvider), isNull);
  });

  testWidgets('dengan biometrik: terkunci dan menutup isi, bukan logout', (tester) async {
    await container.read(preferencesProvider).setBiometrikUntuk(siswa.id);
    await pumpGuard(tester);
    await tester.pump(const Duration(minutes: 5, seconds: 1));
    await tester.pump();
    expect(container.read(sessionProvider), isNull);
    expect(find.byKey(const ValueKey('lock-screen')), findsOneWidget);
    expect(find.text('Beranda').hitTestable(), findsNothing);
  });
}
