import 'dart:async';

import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/transactions/presentation/providers/transactions_providers.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/filter_bar.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/periode_sheet.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/receipt_sheet.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/rekening_koran_sheet.dart';
import 'package:bank_provita/features/transactions/presentation/widgets/ringkasan_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

class TransactionsPage extends ConsumerStatefulWidget {
  const TransactionsPage({this.initialRekeningId, this.bukaKoran = false, super.key});

  /// Dari query `?rekening=` (mis. tombol Rincian di beranda).
  final String? initialRekeningId;

  /// Dari query `?koran=1`: langsung membuka unduh rekening koran.
  final bool bukaKoran;

  @override
  ConsumerState<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends ConsumerState<TransactionsPage> {
  final _scroll = ScrollController();
  final _search = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _applyInitialRekening();
    if (widget.bukaKoran) _jadwalkanKoran();
    _scroll.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(TransactionsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialRekeningId != widget.initialRekeningId) _applyInitialRekening();
    if (!oldWidget.bukaKoran && widget.bukaKoran) _jadwalkanKoran();
  }

  Future<void> _jadwalkanKoran() async {
    await WidgetsBinding.instance.endOfFrame;
    final rekening = mounted ? await ref.read(activeRekeningProvider.future).catchError((_) => null) : null;
    if (mounted && rekening != null) {
      await showRekeningKoranSheet(context, rekening, ref.read(mutasiFilterControllerProvider).periode);
    }
  }

  void _applyInitialRekening() {
    final id = widget.initialRekeningId;
    if (id != null) {
      Future.microtask(() => ref.read(selectedRekeningIdProvider.notifier).select(id));
    }
  }

  void _onScroll() {
    if (_scroll.position.pixels > _scroll.position.maxScrollExtent - 300) {
      ref.read(mutasiListProvider.notifier).loadMore();
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 350),
      () => ref.read(mutasiFilterControllerProvider.notifier).setCari(value),
    );
  }

  void _resetFilter() {
    _search.clear();
    ref.read(mutasiFilterControllerProvider.notifier).reset();
  }

  @override
  Widget build(BuildContext context) {
    final rekeningList = ref.watch(rekeningListProvider).value ?? const <Rekening>[];
    final active = ref.watch(activeRekeningProvider).value;
    final filter = ref.watch(mutasiFilterControllerProvider);
    final ringkasan = ref.watch(ringkasanMutasiProvider);
    final mutasi = ref.watch(mutasiListProvider);
    final filterCtrl = ref.read(mutasiFilterControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref
              ..invalidate(rekeningListProvider)
              ..invalidate(mutasiListProvider);
            try {
              await ref.read(mutasiListProvider.future);
            } on Object {
              // Error tampil lewat ErrorState.
            }
          },
          child: CustomScrollView(
            controller: _scroll,
            slivers: [
              const SliverToBoxAdapter(child: BrandHeader()),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Mutasi Rekening', style: AppTypography.headlineMd),
                            AppSpacing.gapXs,
                            _RekeningPicker(
                              active: active,
                              onTap: rekeningList.length < 2
                                  ? null
                                  : () => _pickRekening(context, rekeningList, active),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        style: TextButton.styleFrom(
                          minimumSize: const Size(0, 36),
                          backgroundColor: AppColors.primarySoftStrong,
                          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter),
                        ),
                        key: const ValueKey('mutasi-koran'),
                        onPressed: active == null
                            ? null
                            : () => showRekeningKoranSheet(context, active, filter.periode),
                        icon: const Icon(Symbols.download, size: 16),
                        label: const Text('PDF'),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: RingkasanCard(ringkasan: ringkasan, rentang: filter.periode.rentang),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: AppSpacing.screen,
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const ValueKey('mutasi-search'),
                          controller: _search,
                          onChanged: _onSearch,
                          textInputAction: TextInputAction.search,
                          decoration: const InputDecoration(
                            hintText: 'Cari keterangan atau no. referensi',
                            prefixIcon: Icon(Symbols.search),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.gutter, AppSpacing.md, 0),
                  child: Row(
                    children: [
                      Material(
                        color: AppColors.hairline,
                        borderRadius: AppRadius.brMd,
                        child: InkWell(
                          key: const ValueKey('mutasi-periode'),
                          borderRadius: AppRadius.brMd,
                          onTap: () => _pickPeriode(filter.periode),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter, vertical: 14),
                            child: Row(
                              children: [
                                const Icon(Symbols.calendar_today, size: 18, color: AppColors.primary),
                                AppSpacing.gapXs,
                                Text(filter.periode.label, style: AppTypography.labelMd),
                                const Icon(Symbols.arrow_drop_down, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutter),
                  child: FilterChips(
                    filter: filter,
                    onArah: filterCtrl.setArah,
                    onKategori: filterCtrl.setKategori,
                    onSemua: () {
                      filterCtrl
                        ..setArah(null)
                        ..setKategori(null);
                    },
                  ),
                ),
              ),
              ...switch (mutasi) {
                AsyncData(:final value) when value.items.isEmpty => [
                  SliverToBoxAdapter(
                    child: EmptyState(
                      key: const ValueKey('mutasi-empty'),
                      title: filter.isDefault ? 'Belum Ada Transaksi' : 'Transaksi Tidak Ditemukan',
                      message: value.query == null
                          ? 'Anda belum punya rekening. Hubungi teller Bank Mini.'
                          : filter.isDefault
                          ? 'Tidak ada transaksi pada periode ini.'
                          : 'Tidak ada transaksi yang cocok pada periode ini. Coba ubah filter atau pencarian.',
                      actionLabel: filter.isDefault ? null : 'Reset Filter',
                      onAction: _resetFilter,
                    ),
                  ),
                ],
                AsyncData(:final value) => _groupedSlivers(value, active),
                AsyncError(:final error) => [
                  SliverToBoxAdapter(
                    child: ErrorState(error: error, onRetry: () => ref.invalidate(mutasiListProvider)),
                  ),
                ],
                _ => [const SliverToBoxAdapter(child: ShimmerList(count: 6))],
              },
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _groupedSlivers(MutasiListState state, Rekening? rekening) {
    final groups = <DateTime, List<Transaksi>>{};
    for (final t in state.items) {
      groups.putIfAbsent(DateTime(t.waktu.year, t.waktu.month, t.waktu.day), () => []).add(t);
    }
    final now = sekarangWib();
    return [
      for (final MapEntry(key: day, value: items) in groups.entries) ...[
        SliverToBoxAdapter(
          child: TransactionGroupHeader(
            title: tanggalRelatif(day, now: now) == tanggal(day)
                ? tanggal(day)
                : tanggalRelatif(day, now: now),
            trailing: tanggalRelatif(day, now: now) == tanggal(day)
                ? DateFormat('EEEE', 'id_ID').format(day)
                : tanggal(day),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: AppSpacing.screen,
            child: ProvitaCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final (i, t) in items.indexed) ...[
                    if (i > 0) const Divider(indent: AppSpacing.md, endIndent: AppSpacing.md),
                    TransactionTile(
                      key: ValueKey('tx-${t.id}'),
                      transaksi: t,
                      onTap: () => showReceiptSheet(context, t, rekening: rekening),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
      if (state.loadingMore)
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Center(child: CircularProgressIndicator()),
          ),
        )
      else if (state.loadMoreError != null)
        SliverToBoxAdapter(
          child: ErrorState(
            error: state.loadMoreError!,
            compact: true,
            onRetry: () => ref.read(mutasiListProvider.notifier).loadMore(ulangi: true),
          ),
        ),
    ];
  }

  Future<void> _pickRekening(BuildContext context, List<Rekening> list, Rekening? active) async {
    final picked = await showProvitaBottomSheet<Rekening>(
      context: context,
      title: 'Pilih Rekening',
      builder: (context) => Column(
        children: [
          for (final r in list)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: TintedIcon(
                icon: ProductStyle.of(r.jenis).icon,
                background: ProductStyle.of(r.jenis).iconBackground,
                foreground: ProductStyle.of(r.jenis).iconColor,
                shape: BoxShape.rectangle,
                size: 40,
                iconSize: 20,
              ),
              title: Text(r.nama),
              subtitle: Text([formatRekening(r.nomor), if (r.ditutup) r.status.label].join(' • ')),
              trailing: r.id == active?.id
                  ? const Icon(Symbols.check_circle, color: AppColors.primary, fill: 1)
                  : null,
              onTap: () => Navigator.of(context).pop(r),
            ),
        ],
      ),
    );
    if (picked != null) ref.read(selectedRekeningIdProvider.notifier).select(picked.id);
  }

  Future<void> _pickPeriode(Periode current) async {
    final picked = await showPeriodeSheet(context, current);
    if (picked != null) ref.read(mutasiFilterControllerProvider.notifier).setPeriode(picked);
  }
}

class _RekeningPicker extends StatelessWidget {
  const _RekeningPicker({required this.active, this.onTap});
  final Rekening? active;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.hairline,
      borderRadius: AppRadius.brFull,
      child: InkWell(
        key: const ValueKey('rekening-picker'),
        borderRadius: AppRadius.brFull,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Symbols.account_balance_wallet, size: 16, color: AppColors.ink),
              AppSpacing.gapXs,
              Flexible(
                child: Text(
                  active == null
                      ? 'Memuat rekening…'
                      : '${active!.nama} • ${samarkanRekening(active!.nomor)}',
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.labelMd,
                ),
              ),
              if (onTap != null) const Icon(Symbols.expand_more, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
