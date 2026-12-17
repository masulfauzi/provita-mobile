import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  late ProviderContainer container;
  late FakeBiometric biometrik;
  late MockNasabahStore server;

  setUp(() async {
    biometrik = FakeBiometric(available: true);
    container = await loggedInContainer(biometric: biometrik);
    server = MockNasabahStore(container.read(mockServerProvider));
  });
  tearDown(() => container.dispose());

  Finder key(String k) => find.byKey(ValueKey(k));

  Future<void> buka(WidgetTester tester, String path) async {
    layarPonsel(tester, tinggi: 6000);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const BankProvitaApp()));
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
    container.read(routerProvider).go(path);
    await tester.pumpAndSettle();
  }

  Future<void> kirim(WidgetTester tester, Map<String, String> isian) async {
    for (final e in isian.entries) {
      await tester.enterText(key('field-${e.key}'), e.value);
    }
    await tester.tap(key('form-submit'));
    await tester.pumpAndSettle();
  }

  testWidgets('ganti password: error per isian, lalu berhasil dan tetap masuk', (tester) async {
    final lain = (await server.login(siswa.noHp, 'Provita2026'))['token'] as String;
    await buka(tester, AppRoutes.changePassword);
    await kirim(tester, {'password_lama': 'salah', 'password': 'Baru2026x', 'password_confirmation': 'beda'});
    expect(find.text('Konfirmasi password tidak sama.'), findsOneWidget);
    await kirim(tester, {'password_confirmation': 'Baru2026x'});
    expect(find.text('Password saat ini salah.'), findsOneWidget);
    await kirim(tester, {'password_lama': 'Provita2026'});
    expect(find.textContaining('Password berhasil diganti'), findsOneWidget);
    expect(container.read(sessionProvider), isNotNull);
    expect((await server.me(tokenSiswa))['nama'], siswa.nama);
    await expectLater(server.me(lain), throwsA(isA<Failure>()), reason: 'perangkat lain dikeluarkan');
  });

  testWidgets('ganti No. HP memperbarui sesi', (tester) async {
    await buka(tester, AppRoutes.changePhone);
    await kirim(tester, {
      'no_hp': '0857-0000-1111',
      'no_hp_confirmation': '6285700001111',
      'password': 'Provita2026',
    });
    expect(container.read(sessionProvider)!.nasabah.noHp, '085700001111');
    expect(find.textContaining('No. HP berhasil diganti'), findsOneWidget);
  });

  testWidgets('ubah data pribadi: isian lama tampil, nilai salah ditolak, lalu tersimpan', (tester) async {
    await buka(tester, AppRoutes.editProfile);
    expect(tester.widget<TextField>(key('field-kode_pos')).controller!.text, '50136');
    await kirim(tester, {'kode_pos': '12'});
    expect(find.text('Kode pos berisi 5 angka.'), findsOneWidget);
    await kirim(tester, {'kode_pos': '50199'});
    expect(find.text('Data pribadi tersimpan.'), findsOneWidget);
    expect((await server.profil(siswa.id))['kode_pos'], '50199');
  });

  testWidgets('keamanan dari deep link: tombol kembali menuju profil', (tester) async {
    await buka(tester, AppRoutes.security);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(key('security-password'), findsNothing);
    expect(find.text('Data Pribadi'), findsOneWidget);
  });

  testWidgets('hapus akun: butuh persetujuan dan password, lalu keluar', (tester) async {
    await container.read(preferencesProvider).setBiometrikUntuk(siswa.id);
    await buka(tester, AppRoutes.deleteAccount);
    expect(find.textContaining('Rekening dan saldo Anda'), findsOneWidget);
    Future<void> hapus(String password) async {
      await kirim(tester, {'password': password});
      await tester.tap(key('delete-confirm'));
      await tester.pumpAndSettle();
    }

    await kirim(tester, {'password': 'Provita2026'});
    expect(key('delete-confirm'), findsNothing, reason: 'belum dicentang');
    await tester.tap(key('delete-paham'));
    await tester.pumpAndSettle();
    await hapus('salah');
    expect(find.text('Password saat ini salah.'), findsOneWidget);
    expect(container.read(sessionProvider), isNotNull);

    await hapus('Provita2026');
    expect(container.read(sessionProvider), isNull);
    expect(find.textContaining('sudah dihapus'), findsOneWidget);
    expect(find.textContaining('Anda bisa aktivasi lagi kapan saja.'), findsOneWidget);
    expect(find.text(siswa.noHp), findsNothing, reason: 'No. HP yang dihapus tidak diisikan lagi');
    expect(container.read(preferencesProvider).biometrikUntuk, isNull);
    await expectLater(server.login(siswa.noHp, 'Provita2026'), throwsA(isA<Failure>()));
    // Data bank tetap ada: identitas yang sama bisa diaktivasi lagi.
    expect((await server.cekAktivasi('0075849201', '25101'))['nama'], siswa.nama);
  });

  testWidgets('hapus akun saat kode wajib: login menampilkan pesan server tentang kode baru', (tester) async {
    container.read(mockServerProvider).kodeAktivasiWajib = true;
    await buka(tester, AppRoutes.deleteAccount);
    await tester.tap(key('delete-paham'));
    await tester.pumpAndSettle();
    await kirim(tester, {'password': 'Provita2026'});
    await tester.tap(key('delete-confirm'));
    await tester.pumpAndSettle();
    expect(find.textContaining('minta kode aktivasi baru ke teller'), findsOneWidget);
    expect(container.read(pesanLogoutProvider), isNull, reason: 'hanya tampil sekali');
  });

  testWidgets('password salah 20 kali: 429 satu jam dengan hitung mundur yang berjalan', (tester) async {
    for (var i = 0; i < 20; i++) {
      await expectLater(server.hapusAkun(siswa.id, 'salah'), throwsA(isA<Failure>()));
    }
    // Dihitung bersama: ganti No. HP dan ganti password ikut tertahan.
    await buka(tester, AppRoutes.changePhone);
    await kirim(tester, {
      'no_hp': '085700001111',
      'no_hp_confirmation': '085700001111',
      'password': 'Provita2026',
    });
    expect(find.textContaining('Terlalu banyak percobaan'), findsOneWidget);
    String sisa() => tester.widget<Text>(find.textContaining('Coba lagi dalam')).data!;
    expect(sisa(), matches(RegExp('^Coba lagi dalam (59|60) menit')));
    await tester.pump(const Duration(minutes: 2));
    expect(sisa(), matches(RegExp('^Coba lagi dalam (57|58) menit')));
    expect(container.read(sessionProvider)!.nasabah.noHp, siswa.noHp);
    await container.read(sessionProvider.notifier).end();
    await tester.pumpAndSettle();
  });

  testWidgets('riwayat login menampilkan perangkat', (tester) async {
    await buka(tester, AppRoutes.loginHistory);
    expect(find.text('Samsung SM-A546E'), findsOneWidget);
  });

  testWidgets('kunci biometrik hanya berubah setelah verifikasi', (tester) async {
    await buka(tester, AppRoutes.security);
    final prefs = container.read(preferencesProvider);
    biometrik.result = false;
    await tester.tap(key('security-biometric'));
    await tester.pumpAndSettle();
    expect(prefs.biometrikUntuk, isNull);
    biometrik.result = true;
    await tester.tap(key('security-biometric'));
    await tester.pumpAndSettle();
    expect(prefs.biometrikUntuk, siswa.id);
    expect(find.textContaining('terkunci setelah 5 menit'), findsOneWidget);
  });
}
