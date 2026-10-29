import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/session.dart';

abstract interface class AuthSource {
  Future<Session> login({required String nomorInduk, required String pin, required Peran peran});
  Future<Session> loginWithBiometric(String nomorInduk);
}
