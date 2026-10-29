import 'package:bank_provita/core/entities/nasabah.dart';

/// Sesi login aktif: token Sanctum + profil nasabah.
class Session {
  const new({required this.token, required this.nasabah});
  final String token;
  final Nasabah nasabah;
}

/// Alasan sesi berakhir, untuk pesan di layar login.
enum LogoutReason { manual, timeout, unauthorized, devicesRevoked }
