import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/features/auth/presentation/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

Future<void> enterPin(WidgetTester tester, String pin) async {
  for (final d in pin.split('')) {
    await tester.tap(find.byKey(ValueKey('key-$d')));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  late ProviderContainer container;

  setUp(() async {
    container = ProviderContainer(overrides: await testOverrides(), retry: (_, _) => null);
  });

  tearDown(() => container.dispose());

  Future<void> pumpLogin(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(wrapPage(const LoginPage(), overrides: const [], container: container));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('login-nomor')), '0075849201');
    await tester.pump();
  }

  testWidgets('PIN benar (123456) memulai sesi', (tester) async {
    await pumpLogin(tester);
    await enterPin(tester, '123456');
    final session = container.read(sessionProvider);
    expect(session, isNotNull);
    expect(session!.nasabah.nama, 'Ahmad Faiz Pratama');
  });

  testWidgets('PIN salah menampilkan sisa percobaan, 3× salah mengunci', (tester) async {
    await pumpLogin(tester);

    await enterPin(tester, '111111');
    expect(container.read(sessionProvider), isNull);
    expect(find.text('PIN salah. Sisa 2 kali percobaan.'), findsOneWidget);

    await enterPin(tester, '222222');
    expect(find.text('PIN salah. Sisa 1 kali percobaan.'), findsOneWidget);

    await enterPin(tester, '333333');
    expect(find.textContaining('Terkunci sementara'), findsOneWidget);

    // Saat terkunci, keypad tidak menerima input.
    await enterPin(tester, '123456');
    expect(container.read(sessionProvider), isNull);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('peran salah ditolak dengan pesan jelas', (tester) async {
    await pumpLogin(tester);
    await tester.tap(find.byKey(const ValueKey('role-guru')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('login-nomor')), '0075849201');
    await enterPin(tester, '123456');
    expect(container.read(sessionProvider), isNull);
    expect(find.textContaining('terdaftar sebagai Siswa'), findsOneWidget);
  });
}
