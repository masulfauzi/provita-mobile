import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/forms/data_pribadi_form.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  late ProviderContainer container;

  setUp(() async {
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

  Finder key(String k) => find.byKey(ValueKey(k));

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.ensureVisible(key(k));
    await tester.pump();
    await tester.tap(key(k));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> buka(WidgetTester tester) async {
    layarPonsel(tester, tinggi: 7200);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const BankProvitaApp()));
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    container.read(routerProvider).go(AppRoutes.login);
    await tester.pumpAndSettle();
    await tap(tester, 'login-activate');
    await tester.pumpAndSettle();
  }

  Future<void> verifikasi(WidgetTester tester, {String id = '0090025039', String rek = '25102'}) async {
    await tester.enterText(key('activation-identitas'), id);
    await tester.enterText(key('activation-rekening'), rek);
    await tap(tester, 'activation-check');
  }

  Future<void> isiData(WidgetTester tester, {bool wali = true, String noHp = '081311112222'}) async {
    final isian = {
      'tempat_lahir': 'Semarang',
      'alamat_jalan': 'Jl. Contoh 1',
      'rt': '3',
      'rw': '5',
      'kelurahan': 'Karangkidul',
      'kecamatan': 'Semarang Tengah',
      'kota': 'Kota Semarang',
      'kode_pos': '50136',
      if (wali) ...{'wali_nama': 'Slamet', 'wali_hp': '+62 812-9876-5432'},
      'no_hp': noHp,
      'no_hp_confirmation': noHp,
      'password': 'Ayu2026ok',
      'password_confirmation': 'Ayu2026ok',
    };
    for (final e in isian.entries) {
      await tester.enterText(key('field-${e.key}'), e.value);
    }
    tester
        .widget<DataPribadiForm>(find.byType(DataPribadiForm))
        .controller
        .pilih('tanggal_lahir', '2010-02-03');
    await tap(tester, 'field-jenis_kelamin-P');
    if (wali) await tap(tester, 'field-wali_hubungan-ibu');
    await tap(tester, 'field-persetujuan');
  }

  testWidgets('alur lengkap: konfirmasi, data, lalu login dengan No. HP terisi', (tester) async {
    await buka(tester);
    await verifikasi(tester);
    expect(find.text('Ayu Lestari'), findsOneWidget);
    expect(find.text('X AKL 1'), findsOneWidget);
    await tap(tester, 'activation-confirm');
    expect(find.textContaining('Selesaikan dalam'), findsOneWidget);
    await isiData(tester);
    periksaKontrasChipTerpilih(tester);
    await tap(tester, 'activation-submit');
    await tester.pumpAndSettle();

    expect(find.text('Masuk ke akun Anda'), findsOneWidget);
    expect(find.textContaining('Aktivasi berhasil'), findsOneWidget);
    expect(tester.widget<TextField>(key('login-no-hp')).controller!.text, '081311112222');
    expect(container.read(sessionProvider), isNull, reason: 'aktivasi tidak otomatis login');

    await tester.enterText(key('login-password'), 'Ayu2026ok');
    await tap(tester, 'login-submit');
    await tester.pumpAndSettle();
    expect(container.read(sessionProvider)!.nasabah.nama, 'Ayu Lestari');
  });

  testWidgets('siswa wajib mengisi data wali', (tester) async {
    await buka(tester);
    await verifikasi(tester);
    await tap(tester, 'activation-confirm');
    await isiData(tester, wali: false);
    await tap(tester, 'activation-submit');
    expect(find.text('Nama orang tua/wali wajib diisi.'), findsOneWidget);
    expect(find.text('Hubungan wajib diisi.'), findsOneWidget);
    expect(find.text('No. HP orang tua/wali wajib diisi.'), findsOneWidget);
  });

  testWidgets('error dari server tampil di isian yang tepat', (tester) async {
    await buka(tester);
    await verifikasi(tester);
    await tap(tester, 'activation-confirm');
    // Nomor ini sudah dipakai akun siswa contoh.
    await isiData(tester, noHp: '081234567801');
    await tap(tester, 'activation-submit');
    final field = tester.widget<TextField>(key('field-no_hp'));
    expect(field.decoration!.errorText, 'No. HP sudah dipakai akun lain.');
    expect(field.controller!.text, '081234567801');
  });

  testWidgets('lewat 15 menit: kembali ke verifikasi, isian data tetap ada', (tester) async {
    await buka(tester);
    await verifikasi(tester);
    await tap(tester, 'activation-confirm');
    await isiData(tester);
    await tester.pump(const Duration(minutes: 15, seconds: 1));
    await tester.pump();
    expect(find.textContaining('sudah habis'), findsOneWidget);
    await tap(tester, 'activation-check');
    await tap(tester, 'activation-confirm');
    expect(tester.widget<TextField>(key('field-alamat_jalan')).controller!.text, 'Jl. Contoh 1');
    expect(tester.widget<TextField>(key('field-password')).controller!.text, isEmpty);
  });

  testWidgets('data tidak cocok, dan akun yang sudah aktif diarahkan ke login', (tester) async {
    await buka(tester);
    await verifikasi(tester, rek: '999');
    expect(find.textContaining('tidak cocok'), findsOneWidget);
    expect(find.text('Sisa 4 kali percobaan.'), findsOneWidget);
    await verifikasi(tester, id: 'nsb-001203', rek: '0012030001');
    expect(find.textContaining('sudah diaktivasi'), findsOneWidget);
    await tap(tester, 'activation-to-login');
    await tester.pumpAndSettle();
    expect(find.text('Masuk ke akun Anda'), findsOneWidget);
  });
}
