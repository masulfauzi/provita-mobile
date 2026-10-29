import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/features/transactions/domain/entities/mutasi_filter.dart';
import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'transactions_providers.g.dart';

/// Rekening yang dipilih pengguna (`null` = rekening utama).
@Riverpod(keepAlive: true)
class SelectedRekeningId extends _$SelectedRekeningId {
  @override
  String? build() => null;
  void select(String? id) => state = id;
}

/// Rekening aktif di layar riwayat.
@riverpod
Future<Rekening?> activeRekening(Ref ref) async {
  final list = await ref.watch(rekeningListProvider.future);
  if (list.isEmpty) return null;
  final selected = ref.watch(selectedRekeningIdProvider);
  return list.where((r) => r.id == selected).firstOrNull ??
      list.where((r) => r.utama).firstOrNull ??
      list.first;
}

@riverpod
class MutasiFilterController extends _$MutasiFilterController {
  @override
  MutasiFilter build() {
    final now = clock.now();
    return MutasiFilter(bulan: DateTime(now.year, now.month));
  }

  void setArah(ArahTransaksi? arah) =>
      state = state.copyWith(arah: arah, clearArah: arah == null, clearKategori: true);
  void setKategori(KategoriTransaksi? kategori) =>
      state = state.copyWith(kategori: kategori, clearKategori: kategori == null, clearArah: true);
  void setCari(String value) => state = state.copyWith(cari: value);
  void setBulan(DateTime bulan) => state = state.copyWith(bulan: DateTime(bulan.year, bulan.month));
  void reset() => state = MutasiFilter(bulan: state.bulan);
}

class MutasiListState {
  const MutasiListState({
    required this.items,
    required this.page,
    required this.hasMore,
    this.loadingMore = false,
  });

  final List<Transaksi> items;
  final int page;
  final bool hasMore;
  final bool loadingMore;

  MutasiListState copyWith({List<Transaksi>? items, int? page, bool? hasMore, bool? loadingMore}) =>
      MutasiListState(
        items: items ?? this.items,
        page: page ?? this.page,
        hasMore: hasMore ?? this.hasMore,
        loadingMore: loadingMore ?? this.loadingMore,
      );
}

/// Daftar mutasi berhalaman (infinite scroll).
@riverpod
class MutasiList extends _$MutasiList {
  MutasiQuery? _query;

  @override
  Future<MutasiListState> build() async {
    ref.watch(dataRevisionProvider);
    final rekening = await ref.watch(activeRekeningProvider.future);
    final filter = ref.watch(mutasiFilterControllerProvider);
    if (rekening == null) return const MutasiListState(items: [], page: 1, hasMore: false);
    _query = MutasiQuery(
      rekeningId: rekening.id,
      bulan: filter.bulan,
      arah: filter.arah,
      kategori: filter.kategori,
      cari: filter.cari,
    );
    final page = (await ref.read(accountsRepositoryProvider).getMutasi(_query!)).getOrThrow();
    return MutasiListState(items: page.items, page: page.page, hasMore: page.hasMore);
  }

  Future<void> loadMore() async {
    final current = state.value;
    final query = _query;
    if (current == null || query == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(current.copyWith(loadingMore: true));
    final result = await ref
        .read(accountsRepositoryProvider)
        .getMutasi(query.copyWith(page: current.page + 1));
    if (!ref.mounted) return;
    final page = result.valueOrNull;
    state = AsyncData(
      page == null
          ? current.copyWith(loadingMore: false, hasMore: false)
          : current.copyWith(
              items: [...current.items, ...page.items],
              page: page.page,
              hasMore: page.hasMore,
              loadingMore: false,
            ),
    );
  }
}

@riverpod
Future<RingkasanArusKas> ringkasanArusKas(Ref ref) async {
  ref.watch(dataRevisionProvider);
  final rekening = await ref.watch(activeRekeningProvider.future);
  final bulan = ref.watch(mutasiFilterControllerProvider.select((f) => f.bulan));
  if (rekening == null) return const RingkasanArusKas(pemasukan: 0, pengeluaran: 0);
  return (await ref.read(accountsRepositoryProvider).getRingkasan(rekening.id, bulan)).getOrThrow();
}
