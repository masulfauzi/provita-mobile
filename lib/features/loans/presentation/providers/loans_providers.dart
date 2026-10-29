import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/features/loans/data/loans_repository_impl.dart';
import 'package:bank_provita/features/loans/data/sources/loans_mock_source.dart';
import 'package:bank_provita/features/loans/data/sources/loans_remote_source.dart';
import 'package:bank_provita/features/loans/domain/entities/loan_settings.dart';
import 'package:bank_provita/features/loans/domain/loans_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'loans_providers.g.dart';

@riverpod
LoansRepository loansRepository(Ref ref) => LoansRepositoryImpl(
  ref.watch(envProvider).useMock
      ? LoansMockSource(ref.watch(mockServerProvider))
      : LoansRemoteSource(ref.watch(dioProvider)),
);

@riverpod
Future<LoanSettings> loanSettings(Ref ref) async =>
    (await ref.watch(loansRepositoryProvider).getSettings()).getOrThrow();

/// "Beri Tahu Saya saat Rilis" (disimpan lokal).
@riverpod
class LoansNotify extends _$LoansNotify {
  @override
  bool build() => ref.watch(preferencesProvider).loansNotify;

  Future<void> enable() async {
    await ref.read(preferencesProvider).setLoansNotify(value: true);
    state = true;
  }
}
