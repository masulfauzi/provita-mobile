import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/session_guard.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../helpers/test_app.dart';

/// Semua path yang bisa dijangkau dari pohon route.
Set<String> paths(List<RouteBase> routes) => {
  for (final r in routes) ...[if (r is GoRoute) r.path, ...paths(r.routes)],
};

const List<String> _tersembunyi = [
  AppRoutes.scan, AppRoutes.qrisPay, AppRoutes.qrReceive, AppRoutes.notifications, AppRoutes.loans, //
  AppRoutes.changePin, AppRoutes.comingSoon,
];

void main() {
  Future<void> bukaAplikasi(WidgetTester tester, ProviderContainer container) async {
    layarPonsel(tester, tinggi: 3600);
    await tester.pumpWidget(UncontrolledProviderScope(container: container, child: const BankProvitaApp()));
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();
  }

  group('flag rilis pertama', () {
    test('fitur tanpa backend tidak punya route', () {
      final rilis = paths(appRoutes(flags: const FeatureFlags()));
      expect(rilis.intersection(_tersembunyi.toSet()), isEmpty);
      expect(
        rilis,
        containsAll([AppRoutes.home, AppRoutes.transactions, AppRoutes.profile, AppRoutes.deleteAccount]),
      );
      expect(paths(appRoutes(flags: const FeatureFlags.simulasi())), containsAll(_tersembunyi));
    });

    test('simulasi hanya menyala dengan data mock di luar prod', () {
      Env env(String flavor, DataSource data) => Env(
        flavor: flavor,
        appName: '',
        apiBaseUrl: '',
        dataSource: data,
        enableDevPanel: false,
        enableSimulasi: true,
      );
      expect(env('dev', DataSource.mock).fiturSimulasi, isTrue);
      expect(env('dev', DataSource.api).fiturSimulasi, isFalse);
      expect(env('prod', DataSource.mock).fiturSimulasi, isFalse);
      expect(testEnv.fiturSimulasi, isFalse);
    });

    test('onboarding tidak menyebut fitur yang mati', () {
      final teks = [
        for (final s in OnboardingPage.slides(const FeatureFlags())) '${s.title} ${s.description} ${s.chip}',
      ].join(' ');
      expect(teks, isNot(matches(RegExp('QRIS|PIN|kantin|transfer', caseSensitive: false))));
      expect(OnboardingPage.slides(const FeatureFlags.simulasi()).length, greaterThan(3));
    });

    testWidgets('tab, beranda, profil, dan keamanan bersih dari fitur yang mati', (tester) async {
      final container = await loggedInContainer();
      addTearDown(container.dispose);
      await bukaAplikasi(tester, container);
      final mati = RegExp('QRIS|QR Saya|Transfer|Pinjam|Limit|Notifikasi|PIN|Perangkat Terdaftar|Segera');
      final nav = tester.widget<ProvitaBottomNav>(find.byType(ProvitaBottomNav));
      expect(nav.items.map((i) => i.label), ['Beranda', 'Mutasi', 'Profil']);
      expect(nav.onQrisTap, isNull);
      expect(find.byKey(const ValueKey('home-notifications')), findsNothing);
      for (final path in [AppRoutes.home, AppRoutes.transactions, AppRoutes.profile, AppRoutes.security]) {
        container.read(routerProvider).go(path);
        await tester.pumpAndSettle();
        expect(find.textContaining(mati), findsNothing, reason: path);
      }
    });

    testWidgets('deep link ke fitur yang mati berakhir di halaman tidak ditemukan', (tester) async {
      final container = await loggedInContainer();
      addTearDown(container.dispose);
      await bukaAplikasi(tester, container);
      for (final path in _tersembunyi) {
        container.read(routerProvider).go(path);
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('not-found')), findsOneWidget, reason: path);
      }
      await tester.tap(find.text('Ke Beranda'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Ahmad Faiz'), findsWidgets);
    });

    testWidgets('simulasi menampilkan kembali QRIS, notifikasi, dan PIN', (tester) async {
      final container = await loggedInContainer(env: testEnv.copyWith(enableSimulasi: true));
      addTearDown(container.dispose);
      await bukaAplikasi(tester, container);
      expect(find.bySemanticsLabel('Scan QRIS'), findsWidgets);
      expect(find.text('Notifikasi'), findsOneWidget);
      container.read(routerProvider).go(AppRoutes.security);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('security-change-pin')), findsOneWidget);
    });
  });

  group('kunci biometrik', () {
    Future<(ProviderContainer, FakeBiometric)> terkunciSaatDibuka() async {
      final bio = FakeBiometric(available: true, result: false);
      final container = await loggedInContainer(biometric: bio);
      addTearDown(container.dispose);
      await container.read(preferencesProvider).setBiometrikUntuk(siswa.id);
      await container.read(sessionProvider.notifier).idle(mintaOtomatis: true);
      return (container, bio);
    }

    testWidgets('mengunci di tengah bottom sheet menutup saldo pada frame berikutnya', (tester) async {
      final container = await loggedInContainer(biometric: FakeBiometric(available: true));
      addTearDown(container.dispose);
      await container.read(preferencesProvider).setBiometrikUntuk(siswa.id);
      await bukaAplikasi(tester, container);
      container.read(routerProvider).go(AppRoutes.transactions);
      await tester.pumpAndSettle();
      await tester.tap(find.byType(TransactionTile).first);
      await tester.pumpAndSettle();
      expect(find.text('Rincian Mutasi'), findsOneWidget);

      await container.read(sessionProvider.notifier).idle();
      await tester.pump();
      expect(find.byKey(const ValueKey('lock-screen')), findsOneWidget);
      expect(find.textContaining('Rp ').hitTestable(), findsNothing);
      // Layar kunci buram dan berada paling atas di SessionGuard.
      final guard = find.descendant(of: find.byType(SessionGuard), matching: find.byType(Stack)).first;
      expect(tester.widget<Stack>(guard).children, hasLength(2));

      await tester.pumpAndSettle();
      expect(find.textContaining('Rp '), findsNothing);
      expect(find.byType(TransactionTile), findsNothing);

      await tester.tap(find.byKey(const ValueKey('lock-unlock')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('lock-screen')), findsNothing);
      expect(find.text('Mutasi Rekening'), findsOneWidget);
    });

    testWidgets('deep link saat terkunci tidak membuka apa pun sampai biometrik berhasil', (tester) async {
      final (container, bio) = await terkunciSaatDibuka();
      await bukaAplikasi(tester, container);
      final router = container.read(routerProvider);
      for (final path in [AppRoutes.editProfile, AppRoutes.home, AppRoutes.login, '/tidak-ada']) {
        router.go(path);
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('lock-screen')), findsOneWidget, reason: path);
        expect(find.textContaining('Rp '), findsNothing, reason: path);
        expect(container.read(sessionProvider), isNull);
      }
      router.go(AppRoutes.editProfile);
      await tester.pumpAndSettle();
      bio.result = true;
      await tester.tap(find.byKey(const ValueKey('lock-unlock')));
      await tester.pumpAndSettle();
      expect(find.text('Data Pribadi'), findsWidgets);
    });

    testWidgets('masuk dengan password dari layar kunci membuka halaman login', (tester) async {
      final (container, _) = await terkunciSaatDibuka();
      await bukaAplikasi(tester, container);
      await tester.tap(find.byKey(const ValueKey('lock-password')));
      await tester.pumpAndSettle();
      expect(find.text('Masuk ke akun Anda'), findsOneWidget);
      expect(
        tester.widget<TextField>(find.byKey(const ValueKey('login-no-hp'))).controller!.text,
        siswa.noHp,
      );
    });
  });

  testWidgets('token ditolak server saat dipakai: kembali ke login dengan penjelasan', (tester) async {
    final container = await loggedInContainer();
    addTearDown(container.dispose);
    await bukaAplikasi(tester, container);
    await container.read(sessionProvider.notifier).end(LogoutReason.unauthorized);
    await tester.pumpAndSettle();
    expect(find.text('Sesi berakhir. Silakan masuk kembali.'), findsOneWidget);
  });
}
