import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/features/home/data/home_repository_impl.dart';
import 'package:bank_provita/features/home/data/sources/home_mock_source.dart';
import 'package:bank_provita/features/home/data/sources/home_remote_source.dart';
import 'package:bank_provita/features/home/domain/entities/pengumuman.dart';
import 'package:bank_provita/features/home/domain/home_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_providers.g.dart';

@riverpod
HomeRepository homeRepository(Ref ref) => HomeRepositoryImpl(
  ref.watch(envProvider).useMock
      ? HomeMockSource(ref.watch(mockServerProvider))
      : HomeRemoteSource(ref.watch(dioProvider)),
);

@riverpod
Future<List<Pengumuman>> pengumuman(Ref ref) async {
  ref.watch(dataRevisionProvider);
  return (await ref.watch(homeRepositoryProvider).getPengumuman()).getOrThrow();
}
