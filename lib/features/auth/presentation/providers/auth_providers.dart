import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/security/device_name.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/features/auth/data/auth_repository_impl.dart';
import 'package:bank_provita/features/auth/data/sources/auth_mock_source.dart';
import 'package:bank_provita/features/auth/data/sources/auth_remote_source.dart';
import 'package:bank_provita/features/auth/data/sources/auth_source.dart';
import 'package:bank_provita/features/auth/domain/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_providers.g.dart';

@riverpod
AuthSource authSource(Ref ref) {
  if (ref.watch(envProvider).useMock) return AuthMockSource(ref.watch(mockServerProvider));
  return AuthRemoteSource(ref.watch(dioProvider), deviceName: readDeviceName);
}

@riverpod
AuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(ref.watch(authSourceProvider), ref.watch(secureStoreProvider));
