import 'package:bank_provita/features/transactions/presentation/pages/transactions_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  late ProviderContainer container;

  setUp(() async => container = await loggedInContainer());
  tearDown(() => container.dispose());

  Future<void> pumpPage(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 3600);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(wrapPage(const TransactionsPage(), overrides: const [], container: container));
    await tester.pumpAndSettle();
  }

  testWidgets('filter Masuk menyembunyikan transaksi keluar', (tester) async {
    await pumpPage(tester);
    expect(find.text('Kantin Bu Sri'), findsWidgets);
    expect(find.text('Bima Arya'), findsWidgets);

    await tester.tap(find.byKey(const ValueKey('filter-masuk')));
    await tester.pumpAndSettle();
    expect(find.text('Bima Arya'), findsWidgets);
    expect(find.text('\u2212Rp 15.000'), findsNothing);
  });

  testWidgets('filter kategori Transfer hanya menampilkan transfer', (tester) async {
    await pumpPage(tester);
    await tester.ensureVisible(find.byKey(const ValueKey('filter-transfer')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('filter-transfer')));
    await tester.pumpAndSettle();
    expect(find.text('Bima Arya'), findsWidgets);
    expect(find.text('Teller Bank Mini SMKN 2'), findsNothing);
  });

  testWidgets('pencarian tanpa hasil menampilkan kondisi kosong & reset', (tester) async {
    await pumpPage(tester);
    await tester.enterText(find.byKey(const ValueKey('mutasi-search')), 'zzzz-tidak-ada');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Belum Ada Transaksi'), findsOneWidget);

    await tester.tap(find.text('Reset Filter'));
    await tester.pumpAndSettle();
    expect(find.text('Belum Ada Transaksi'), findsNothing);
    expect(find.text('Kantin Bu Sri'), findsWidgets);
  });
}
