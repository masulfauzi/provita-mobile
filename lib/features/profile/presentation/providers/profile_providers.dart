import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/features/profile/data/profile_repository_impl.dart';
import 'package:bank_provita/features/profile/data/sources/profile_mock_source.dart';
import 'package:bank_provita/features/profile/data/sources/profile_remote_source.dart';
import 'package:bank_provita/features/profile/domain/profile_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_providers.g.dart';

@riverpod
ProfileRepository profileRepository(Ref ref) => ProfileRepositoryImpl(
  ref.watch(envProvider).useMock
      ? ProfileMockSource(ref.watch(mockServerProvider), session: () => ref.read(sessionProvider))
      : ProfileRemoteSource(ref.watch(dioProvider)),
);

/// Data pribadi dan riwayat login nasabah yang sedang masuk.
@riverpod
Future<ProfilNasabah> profilNasabah(Ref ref) async {
  ref.watch(dataRevisionProvider);
  return (await ref.watch(profileRepositoryProvider).getProfil()).getOrThrow();
}

/// Versi aplikasi untuk ditampilkan di profil.
@riverpod
Future<String> appVersion(Ref ref) async {
  final info = await PackageInfo.fromPlatform();
  return '${info.version} (${info.buildNumber})';
}
