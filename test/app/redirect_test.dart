import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

String? redirect(String path, {bool loggedIn = false, bool onboarded = true, LogoutReason? reason}) {
  final uri = Uri.parse(path);
  return resolveRedirect(
    location: uri.path,
    uri: uri,
    loggedIn: loggedIn,
    onboarded: onboarded,
    logoutReason: reason,
  );
}

void main() {
  test('splash tidak pernah di-redirect', () {
    expect(redirect(AppRoutes.splash), isNull);
  });

  test('belum onboarding diarahkan ke onboarding', () {
    expect(redirect(AppRoutes.home, onboarded: false), AppRoutes.onboarding);
    expect(redirect(AppRoutes.onboarding, onboarded: false), isNull);
  });

  test('belum login diarahkan ke login dengan tujuan semula', () {
    expect(redirect('/riwayat?rekening=rek-02'), '/login?from=%2Friwayat%3Frekening%3Drek-02');
  });

  test('logout manual tidak menyimpan tujuan', () {
    expect(redirect(AppRoutes.profile, reason: LogoutReason.manual), AppRoutes.login);
  });

  test('sudah login di halaman publik diarahkan ke beranda atau tujuan', () {
    expect(redirect(AppRoutes.login, loggedIn: true), AppRoutes.home);
    expect(redirect('/login?from=%2Fkeamanan', loggedIn: true), '/keamanan');
    expect(redirect('/login?from=https%3A%2F%2Fjahat.com', loggedIn: true), AppRoutes.home);
  });

  test('halaman terlindungi boleh dibuka saat login', () {
    expect(redirect(AppRoutes.transactions, loggedIn: true), isNull);
  });
}
