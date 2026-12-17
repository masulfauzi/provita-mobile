import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/features/qris/presentation/pages/scan_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('simulasi tanpa kamera: QR rusak ditolak lalu bisa diulang', (tester) async {
    layarPonsel(tester);
    final container = await loggedInContainer(env: testEnv.copyWith(enableSimulasi: true));
    addTearDown(container.dispose);
    expect(testEnv.dataSource, DataSource.mock);
    await tester.pumpWidget(wrapPage(const ScanPage(), overrides: const [], container: container));
    await tester.pumpAndSettle();
    expect(find.text('Simulasi tanpa kamera'), findsOneWidget);
    expect(find.byKey(const ValueKey('scan-manual')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('scan-sample')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('QR rusak (CRC salah)'));
    await tester.pumpAndSettle();
    expect(find.text('QR Tidak Dikenali'), findsOneWidget);

    await tester.tap(find.text('Coba Pindai Ulang'));
    await tester.pumpAndSettle();
    expect(find.text('Simulasi tanpa kamera'), findsOneWidget);
  });
}
