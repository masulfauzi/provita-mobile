/// Nama path route. Navigasi antarfitur selalu lewat konstanta ini,
/// bukan dengan meng-import halaman fitur lain.
abstract final class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const activation = '/aktivasi';

  /// Tempat menunggu selama aplikasi terkunci; tampilannya ditutup layar kunci.
  static const lock = '/terkunci';

  // Tab bottom nav.
  static const home = '/beranda';
  static const transactions = '/riwayat';
  static const notifications = '/notifikasi';
  static const profile = '/profil';

  // Layar penuh.
  static const scan = '/scan';
  static const qrisPay = '/qris/bayar';
  static const qrReceive = '/qr-saya';
  static const editProfile = '/profil/ubah';
  static const changePhone = '/profil/no-hp';
  static const changePassword = '/profil/password';
  static const loginHistory = '/profil/riwayat-login';
  static const deleteAccount = '/profil/hapus-akun';
  static const security = '/keamanan';
  static const changePin = '/keamanan/ubah-pin';
  static const loans = '/pinjaman';
  static const comingSoon = '/segera-hadir';
  static const devGallery = '/dev/gallery';

  /// Route yang boleh dibuka tanpa login.
  static const Set<String> public = {splash, onboarding, login, activation};

  static String comingSoonFor(String title) =>
      Uri(path: comingSoon, queryParameters: {'judul': title}).toString();
}
