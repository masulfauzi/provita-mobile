import 'package:bank_provita/core/accounts/accounts_mock_source.dart';
import 'package:bank_provita/core/accounts/accounts_remote_source.dart';
import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_repository_impl.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'accounts_repository.dart';

/// Pemilih sumber data: `DATA_SOURCE=mock` → mock, `api` → remote.
final accountsSourceProvider = Provider<AccountsSource>((ref) {
  if (ref.watch(envProvider).useMock) {
    return AccountsMockSource(
      ref.watch(mockServerProvider),
      currentUserId: () => ref.read(sessionProvider)?.nasabah.id,
    );
  }
  return AccountsRemoteSource(ref.watch(dioProvider));
});

final accountsRepositoryProvider = Provider<AccountsRepository>(
  (ref) => AccountsRepositoryImpl(ref.watch(accountsSourceProvider)),
);

/// Semua rekening milik nasabah yang login, termasuk yang ditutup. Kosong saat
/// belum login atau terkunci, sehingga saldo tidak tertinggal di memori.
final rekeningListProvider = FutureProvider<List<Rekening>>((ref) async {
  ref.watch(dataRevisionProvider);
  if (ref.watch(sessionProvider.select((s) => s?.nasabah.id)) == null) return const [];
  return (await ref.watch(accountsRepositoryProvider).getRekening()).getOrThrow();
});

/// Transaksi terakhir lintas rekening (beranda).
final transaksiTerakhirProvider = FutureProvider<List<Transaksi>>((ref) async {
  ref.watch(dataRevisionProvider);
  if (ref.watch(sessionProvider.select((s) => s?.nasabah.id)) == null) return const [];
  return (await ref.watch(accountsRepositoryProvider).getTransaksiTerakhir()).getOrThrow();
});

/// Status sembunyikan/tampilkan saldo, dibagi antar layar.
final saldoHiddenProvider = NotifierProvider<SaldoHidden, bool>(SaldoHidden.new);

class SaldoHidden extends Notifier<bool> {
  @override
  bool build() => false;
  void toggle() => state = !state;
}
