import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/features/auth/presentation/pages/login_page.dart';
import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  late ProviderContainer container;

  setUp(() async {
    // Jam server tiruan mengikuti jam palsu milik widget test.
    final server = MockServer(
      bundle: rootBundle,
      minDelay: Duration.zero,
      maxDelay: Duration.zero,
      clock: () => clock.now(),
    );
    container = ProviderContainer(
      overrides: await testOverrides(server: server),
      retry: (_, _) => null,
    );
  });
  tearDown(() => container.dispose());

  Future<void> buka(WidgetTester tester) async {
    layarPonsel(tester);
    await tester.pumpWidget(wrapPage(const LoginPage(), overrides: const [], container: container));
    await tester.pumpAndSettle();
  }

  Future<void> masuk(WidgetTester tester, String noHp, String password) async {
    await tester.enterText(find.byKey(const ValueKey('login-no-hp')), noHp);
    await tester.enterText(find.byKey(const ValueKey('login-password')), password);
    await tester.tap(find.byKey(const ValueKey('login-submit')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }

  testWidgets('No. HP dan password benar memulai sesi', (tester) async {
    await buka(tester);
    await masuk(tester, '+62 812-3456-7801', 'Provita2026');
    expect(container.read(sessionProvider)!.nasabah.nama, 'Ahmad Faiz Pratama');
  });

  testWidgets('isian kosong atau salah format tidak dikirim', (tester) async {
    await buka(tester);
    await masuk(tester, '0812', '');
    expect(find.text('Format No. HP tidak valid.'), findsOneWidget);
    expect(find.text('Password wajib diisi.'), findsOneWidget);
    expect(find.byKey(const ValueKey('login-error')), findsNothing);
  });

  testWidgets('password salah: sisa percobaan, lalu hitung mundur dari server', (tester) async {
    await buka(tester);
    for (final sisa in [4, 3, 2, 1]) {
      await masuk(tester, '081234567801', 'Salah1234');
      expect(find.text('No. HP atau password salah.'), findsOneWidget);
      expect(find.text('Sisa $sisa kali percobaan.'), findsOneWidget);
    }
    await masuk(tester, '081234567801', 'Salah1234');
    expect(find.textContaining('Tidak ada sisa percobaan'), findsOneWidget);

    // Percobaan berikutnya ditolak 429; password benar pun harus menunggu.
    await masuk(tester, '081234567801', 'Provita2026');
    expect(container.read(sessionProvider), isNull);
    expect(find.textContaining('Terlalu banyak percobaan'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^Tunggu (1 menit|\d+ detik)')), findsOneWidget);

    await tester.pump(const Duration(seconds: 61));
    expect(find.textContaining(RegExp(r'^Tunggu \d')), findsNothing);
    expect(find.text('Silakan coba lagi sekarang.'), findsOneWidget);
    await masuk(tester, '081234567801', 'Provita2026');
    expect(container.read(sessionProvider), isNotNull);
  });

  testWidgets('bantuan menjelaskan reset akun oleh teller, tanpa PIN', (tester) async {
    await buka(tester);
    await tester.tap(find.byKey(const ValueKey('login-help')));
    await tester.pumpAndSettle();
    expect(find.textContaining('mereset akun'), findsOneWidget);
    expect(find.textContaining('aktivasi ulang'), findsOneWidget);
    expect(find.textContaining('PIN'), findsNothing);
  });
}
