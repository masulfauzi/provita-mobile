import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:bank_provita/features/auth/domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.source, this.secureStore);
  final AuthSource source;
  final SecureStore secureStore;

  @override
  Future<Result<Session>> login({required String nomorInduk, required String pin, required Peran peran}) =>
      guardCall(() => source.login(nomorInduk: nomorInduk, pin: pin, peran: peran));

  @override
  Future<Result<Session>> loginWithBiometric(SavedAccount account) =>
      guardCall(() => source.loginWithBiometric(account.nomorInduk));

  @override
  Future<SavedAccount?> savedAccount() => secureStore.readSavedAccount();

  @override
  Future<void> saveAccount(SavedAccount account) => secureStore.writeSavedAccount(account);

  @override
  Future<void> forgetAccount() => secureStore.deleteSavedAccount();
}
