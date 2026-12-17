import 'package:bank_provita/core/entities/nasabah.dart';

/// Sesi login aktif: Bearer token + profil nasabah.
class Session {
  const new({required this.token, required this.nasabah, this.kedaluwarsa});
  final String token;
  final Nasabah nasabah;

  /// Informasi saja; keputusan berlaku tidaknya token selalu dari server (401).
  final DateTime? kedaluwarsa;

  Session copyWith({Nasabah? nasabah}) =>
      Session(token: token, nasabah: nasabah ?? this.nasabah, kedaluwarsa: kedaluwarsa);
}

/// Alasan sesi berakhir, untuk pesan di layar login.
enum LogoutReason { manual, timeout, unauthorized, accountDeleted }
