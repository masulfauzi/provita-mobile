import 'dart:typed_data';

import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/files/file_saver.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/transactions/presentation/pages/transactions_page.dart';
import 'package:bank_provita/features/transactions/presentation/providers/transactions_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

/// Membungkus sumber mock: mencatat query dan bisa menggagalkan halaman tertentu.
class _Mata implements AccountsSource {
  _Mata(this.asli);
  final AccountsSource asli;
  final query = <MutasiQuery>[];
  int? gagalHalaman;
  Failure? gagalPdf;

  @override
  Future<MutasiPage> getMutasi(MutasiQuery q) async {
    query.add(q);
    if (q.page == gagalHalaman) throw const Failure.network();
    return await asli.getMutasi(q);
  }

  @override
  Future<List<Rekening>> getRekening() => asli.getRekening();
  @override
  Future<List<Transaksi>> getTransaksiTerakhir(int limit) => asli.getTransaksiTerakhir(limit);
  @override
  Future<RekeningKoran> unduhRekeningKoran(Rekening rekening, Periode periode) async =>
      gagalPdf == null ? await asli.unduhRekeningKoran(rekening, periode) : throw gagalPdf!;
}

class _Penyimpan implements FileSaver {
  final nama = <String>[];
  @override
  bool get bisaSimpan => true;
  @override
  Future<bool> simpanPdf(String n, Uint8List bytes) async {
    nama.add('simpan $n');
    return true;
  }

  @override
  Future<void> bagikanPdf(String n, Uint8List bytes) async => nama.add('bagikan $n');
}

void main() {
  late ProviderContainer container;
  late _Mata mata;
  late _Penyimpan penyimpan;

  setUp(() async {
    final asal = await loggedInContainer();
    addTearDown(asal.dispose);
    mata = _Mata(asal.read(accountsSourceProvider));
    penyimpan = _Penyimpan();
    container = await loggedInContainer(
      overrides: [
        accountsSourceProvider.overrideWithValue(mata),
        fileSaverProvider.overrideWithValue(penyimpan),
      ],
    );
  });
  tearDown(() => container.dispose());

  Future<void> pumpPage(WidgetTester tester) async {
    layarPonsel(tester, tinggi: 3000);
    await tester.pumpWidget(wrapPage(const TransactionsPage(), overrides: const [], container: container));
    await tester.pumpAndSettle();
  }

  Future<void> tapFilter(WidgetTester tester, String nama) async {
    await tester.ensureVisible(find.byKey(ValueKey('filter-$nama')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('filter-$nama')));
    await tester.pumpAndSettle();
  }

  Iterable<Transaksi> tampil(WidgetTester tester) =>
      tester.widgetList<TransactionTile>(find.byType(TransactionTile)).map((t) => t.transaksi);

  testWidgets('filter dikirim ke server; ringkasan periode tidak berubah', (tester) async {
    await pumpPage(tester);
    final awal = container.read(ringkasanMutasiProvider)!.totalMasukSen;
    await tapFilter(tester, 'masuk');
    await tapFilter(tester, 'koreksi');
    periksaKontrasChipTerpilih(tester);
    expect(mata.query.last.arah, ArahTransaksi.masuk);
    expect(mata.query.last.kategori, KategoriTransaksi.koreksi);
    expect(tampil(tester).single.keterangan, 'Koreksi penarikan tunai');
    expect(container.read(ringkasanMutasiProvider)!.totalMasukSen, awal);
  });

  testWidgets('pencarian tanpa hasil menampilkan kondisi kosong & reset', (tester) async {
    await pumpPage(tester);
    await tester.enterText(find.byKey(const ValueKey('mutasi-search')), 'zzzz-tidak-ada');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(mata.query.last.cari, 'zzzz-tidak-ada');
    expect(find.text('Transaksi Tidak Ditemukan'), findsOneWidget);

    await tester.tap(find.text('Reset Filter'));
    await tester.pumpAndSettle();
    expect(tampil(tester), isNotEmpty);
  });

  testWidgets('menggulir memuat semua halaman tanpa duplikat; gagal bisa diulang', (tester) async {
    await pumpPage(tester);
    final total = container.read(mutasiListProvider).value!.total;
    expect(total, greaterThan(50));
    mata.gagalHalaman = 2;
    final notifier = container.read(mutasiListProvider.notifier);
    await notifier.loadMore();
    await tester.pumpAndSettle();
    var state = container.read(mutasiListProvider).value!;
    expect(state.loadMoreError, isNotNull);
    expect(state.items, hasLength(25), reason: 'daftar yang sudah tampil tidak hilang');

    // Gulir biasa tidak mengulang terus; tombol "Coba lagi" yang mengulang.
    final jumlah = mata.query.length;
    await notifier.loadMore();
    expect(mata.query, hasLength(jumlah));
    mata.gagalHalaman = null;
    await notifier.loadMore(ulangi: true);
    while (container.read(mutasiListProvider).value!.hasMore) {
      await notifier.loadMore();
    }
    state = container.read(mutasiListProvider).value!;
    expect(state.items, hasLength(total));
    expect(state.items.map((t) => t.id).toSet(), hasLength(total));
    await tester.pumpAndSettle();
  });

  testWidgets('rincian mutasi jujur: tanpa laporan palsu dan status karangan', (tester) async {
    await pumpPage(tester);
    await tester.tap(find.byType(TransactionTile).first);
    await tester.pumpAndSettle();
    expect(find.text('Rincian Mutasi'), findsOneWidget);
    expect(find.text('Petugas'), findsOneWidget);
    expect(find.text('Saldo setelah transaksi'), findsOneWidget);
    expect(find.textContaining('Laporkan'), findsNothing);
    expect(find.textContaining('Terverifikasi'), findsNothing);
  });

  group('rekening koran', () {
    testWidgets('diunduh sekali lalu disimpan atau dibagikan', (tester) async {
      await pumpPage(tester);
      await tester.tap(find.byKey(const ValueKey('mutasi-koran')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('koran-bagikan')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('koran-simpan')));
      await tester.pumpAndSettle();
      expect(penyimpan.nama, [startsWith('bagikan rekening-koran-25101-'), startsWith('simpan ')]);
      expect(find.text('Rekening koran tersimpan.'), findsOneWidget);
    });

    testWidgets('gagal unduh tampil di lembar, tidak ada file tersimpan', (tester) async {
      mata.gagalPdf = const Failure.badResponse();
      await pumpPage(tester);
      await tester.tap(find.byKey(const ValueKey('mutasi-koran')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('koran-simpan')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('koran-error')), findsOneWidget);
      expect(penyimpan.nama, isEmpty);
    });
  });
}
