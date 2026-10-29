import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/result/result.dart';

abstract interface class AuthRepository {
  /// Login dengan NIS/NIP/no. rekening + PIN 6 digit.
  Future<Result<Session>> login({required String nomorInduk, required String pin, required Peran peran});

  /// Login setelah verifikasi biometrik berhasil di perangkat.
  Future<Result<Session>> loginWithBiometric(SavedAccount account);

  Future<SavedAccount?> savedAccount();
  Future<void> saveAccount(SavedAccount account);
  Future<void> forgetAccount();
}
