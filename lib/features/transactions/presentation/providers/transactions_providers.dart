import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/features/transactions/domain/entities/mutasi_filter.dart';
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

/// Rekening aktif di layar mutasi.
@riverpod
Future<Rekening?> activeRekening(Ref ref) async {
  final selected = ref.watch(selectedRekeningIdProvider);
  final list = await ref.watch(rekeningListProvider.future);
  return list.where((r) => r.id == selected).firstOrNull ?? list.pilihanAwal;
}

@riverpod
class MutasiFilterController extends _$MutasiFilterController {
  @override
  MutasiFilter build() => MutasiFilter(periode: Periode.tigaBulanTerakhir(sekarangWib()));

  void setArah(ArahTransaksi? arah) => state = state.copyWith(arah: () => arah);
  void setKategori(KategoriTransaksi? kategori) => state = state.copyWith(kategori: () => kategori);
  void setCari(String value) {
    if (value.trim() != state.cari) state = state.copyWith(cari: value.trim());
  }

  void setPeriode(Periode periode) => state = state.copyWith(periode: periode);
  void reset() => state = MutasiFilter(periode: state.periode);
}

class MutasiListState {
  const MutasiListState({
    required this.items,
    required this.page,
    required this.hasMore,
    this.query,
    this.ringkasan,
    this.total = 0,
    this.loadingMore = false,
    this.loadMoreError,
  });

  final List<Transaksi> items;
  final int page;
  final bool hasMore;

  /// Filter yang menghasilkan [items]; `null` bila nasabah tidak punya rekening.
  final MutasiQuery? query;
  final RingkasanMutasi? ringkasan;
  final int total;
  final bool loadingMore;

  /// Gagal memuat halaman berikutnya; daftar yang sudah ada tetap tampil.
  final Failure? loadMoreError;

  MutasiListState _copy({
    List<Transaksi>? items,
    int? page,
    bool? hasMore,
    bool loadingMore = false,
    Failure? loadMoreError,
  }) => MutasiListState(
    items: items ?? this.items,
    page: page ?? this.page,
    hasMore: hasMore ?? this.hasMore,
    query: query,
    ringkasan: ringkasan,
    total: total,
    loadingMore: loadingMore,
    loadMoreError: loadMoreError,
  );
}

/// Daftar mutasi berhalaman (infinite scroll) beserta ringkasan periodenya.
@riverpod
class MutasiList extends _$MutasiList {
  @override
  Future<MutasiListState> build() async {
    ref.watch(dataRevisionProvider);
    final filter = ref.watch(mutasiFilterControllerProvider);
    final rekening = await ref.watch(activeRekeningProvider.future);
    if (rekening == null) return const MutasiListState(items: [], page: 1, hasMore: false);
    final query = MutasiQuery(
      rekeningId: rekening.id,
      periode: filter.periode,
      arah: filter.arah,
      kategori: filter.kategori,
      cari: filter.cari,
    );
    final page = (await ref.read(accountsRepositoryProvider).getMutasi(query)).getOrThrow();
    return MutasiListState(
      items: page.items,
      page: page.page,
      hasMore: page.hasMore,
      total: page.total,
      query: query,
      ringkasan: page.ringkasan,
    );
  }

  /// [ulangi] memuat lagi halaman yang tadi gagal (hanya dari tombol, bukan gulir).
  Future<void> loadMore({bool ulangi = false}) async {
    final current = state.value;
    final query = current?.query;
    if (state.isLoading || current == null || query == null || !current.hasMore || current.loadingMore) {
      return;
    }
    if (current.loadMoreError != null && !ulangi) return;
    state = AsyncData(current._copy(loadingMore: true));
    final result = await ref
        .read(accountsRepositoryProvider)
        .getMutasi(query.copyWith(page: current.page + 1));
    // Filter atau rekening berganti selagi menunggu: hasil ini sudah basi.
    if (!ref.mounted || state.isLoading || state.value?.query != query) return;
    state = AsyncData(switch (result) {
      Success(:final value) => current._copy(
        // Transaksi baru bisa menggeser halaman, jadi buang yang sudah ada.
        items: [...current.items, ...value.items.where((t) => !current.items.any((lama) => lama.id == t.id))],
        page: value.page,
        hasMore: value.hasMore,
      ),
      Err(:final failure) => current._copy(loadMoreError: failure),
    });
  }
}

/// Ringkasan untuk rekening & periode yang sedang dipilih; `null` selama dimuat.
/// Selama hanya filter yang berubah, nilai lama tetap benar dan tetap tampil.
@riverpod
RingkasanMutasi? ringkasanMutasi(Ref ref) {
  final data = ref.watch(mutasiListProvider).value;
  final rekening = ref.watch(activeRekeningProvider).value;
  final periode = ref.watch(mutasiFilterControllerProvider.select((f) => f.periode));
  final query = data?.query;
  if (query == null || query.rekeningId != rekening?.id || query.periode != periode) return null;
  return data!.ringkasan;
}
