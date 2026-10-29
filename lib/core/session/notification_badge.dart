import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Jumlah notifikasi belum dibaca untuk badge (beranda, bottom nav).
/// Port di core; di-override oleh `app/` dengan provider fitur notifikasi
/// agar fitur lain tidak perlu meng-import fitur notifikasi.
final unreadNotificationCountProvider = Provider<int>((ref) => 0);
