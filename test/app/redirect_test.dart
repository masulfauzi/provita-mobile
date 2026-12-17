import 'package:bank_provita/app/router.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:flutter_test/flutter_test.dart';

String? redirect(
  String path, {
  bool loggedIn = false,
  bool onboarded = true,
  bool locked = false,
  LogoutReason? reason,
}) {
  final uri = Uri.parse(path);
  return resolveRedirect(
    location: uri.path,
    uri: uri,
    loggedIn: loggedIn,
    onboarded: onboarded,
    locked: locked,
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

  test('aktivasi boleh dibuka tanpa login', () {
    expect(redirect(AppRoutes.activation), isNull);
    expect(redirect(AppRoutes.activation, loggedIn: true), AppRoutes.home);
  });

  test('deep link berskema: tujuan bertahan lewat layar kunci dan login', () {
    const tautan = 'bankprovita://app/riwayat?rekening=a';
    expect(redirect(tautan, locked: true), '/terkunci?from=%2Friwayat%3Frekening%3Da');
    expect(redirect(tautan), '/login?from=%2Friwayat%3Frekening%3Da');
    expect(redirect('/terkunci?from=%2Friwayat%3Frekening%3Da', loggedIn: true), '/riwayat?rekening=a');
  });

  group('terkunci', () {
    test('semua tujuan ditahan dan diingat', () {
      expect(redirect('/riwayat?rekening=a', locked: true), '/terkunci?from=%2Friwayat%3Frekening%3Da');
      expect(redirect(AppRoutes.login, locked: true), AppRoutes.lock);
      expect(redirect('/login?from=%2Fprofil', locked: true), '/terkunci?from=%2Fprofil');
      expect(redirect('/terkunci?from=%2Fprofil', locked: true), isNull);
    });

    test('setelah dibuka kembali ke tujuan; bila token ditolak ke login', () {
      expect(redirect('/terkunci?from=%2Fprofil', loggedIn: true), '/profil');
      expect(redirect(AppRoutes.lock, loggedIn: true), AppRoutes.home);
      expect(
        redirect('/terkunci?from=%2Fprofil', reason: LogoutReason.unauthorized),
        '/login?from=%2Fprofil',
      );
      expect(redirect('/terkunci?from=%2Fprofil', reason: LogoutReason.manual), AppRoutes.login);
    });

    test('from tidak bisa membuat putaran', () {
      expect(redirect('/terkunci?from=%2Fterkunci%3Ffrom%3Dx', loggedIn: true), AppRoutes.home);
      expect(redirect('/login?from=%2Faktivasi', loggedIn: true), AppRoutes.home);
    });
  });
}
