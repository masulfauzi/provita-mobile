import 'dart:convert';
import 'dart:typed_data';

import 'package:bank_provita/core/accounts/accounts_mock_store.dart';
import 'package:bank_provita/core/accounts/accounts_remote_source.dart';
import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/accounts/accounts_source.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/utils/formatters.dart';

/// Rekening & mutasi dari `assets/mock/accounts` dan `assets/mock/transactions`,
/// dengan aturan yang sama seperti server.
class AccountsMockSource implements AccountsSource {
  new(this.server, {required this.currentUserId}) : store = AccountsMockStore(server);

  final MockServer server;
  final AccountsMockStore store;
  final String? Function() currentUserId;

  String get _userId => currentUserId() ?? (throw const Failure.unauthorized());

  Future<Rekening> _milikSendiri(String id) async =>
      (await store.rekening(_userId)).where((r) => r.id == id).firstOrNull ??
      (throw failureFromResponse(404, null));

  Future<List<Transaksi>> _periode(String rekeningId, Periode p) async {
    if (p.dari.isAfter(p.sampai)) _tolak('Tanggal awal harus sebelum tanggal akhir.');
    if (p.melebihiBatas) _tolak('Rentang tanggal maksimal 3 bulan.');
    final akhir = DateTime(p.sampai.year, p.sampai.month, p.sampai.day + 1);
    return [
      if (!server.isEmptyScenario)
        for (final t in await store.semuaTransaksi())
          if (t.rekeningId == rekeningId && !t.waktu.isBefore(p.dari) && t.waktu.isBefore(akhir)) t,
    ];
  }

  Never _tolak(String pesan) => throw failureFromResponse(422, {
    'message': pesan,
    'errors': {
      'dari': [pesan],
    },
  });

  @override
  Future<List<Rekening>> getRekening() => server.request(() async => List.of(await store.rekening(_userId)));

  @override
  Future<MutasiPage> getMutasi(MutasiQuery q) => server.request(() async {
    final rekening = await _milikSendiri(q.rekeningId);
    final periode = await _periode(q.rekeningId, q.periode);
    final cari = q.cari.trim().toLowerCase();
    final cocok = [
      for (final t in periode)
        if ((q.arah == null || t.arah == q.arah) &&
            (q.kategori == null || t.kategori == q.kategori) &&
            (cari.isEmpty || '${t.judul}\n${t.referensi}'.toLowerCase().contains(cari)))
          t,
    ];
    final start = (q.page - 1) * q.perPage;
    final items = cocok.skip(start).take(q.perPage).toList();
    return MutasiPage(
      items: items,
      page: q.page,
      hasMore: start + items.length < cocok.length,
      total: cocok.length,
      ringkasan: _ringkasan(periode, rekening),
    );
  });

  RingkasanMutasi _ringkasan(List<Transaksi> list, Rekening rekening) {
    int jumlah(Iterable<Transaksi> l) => l.fold(0, (a, t) => a + t.nominalSen);
    final masuk = list.where((t) => t.masuk);
    final keluar = list.where((t) => !t.masuk);
    final akhir = list.firstOrNull?.saldoSetelahSen ?? rekening.saldoSen;
    return RingkasanMutasi(
      saldoAwalSen: akhir - jumlah(masuk) + jumlah(keluar),
      totalMasukSen: jumlah(masuk),
      totalKeluarSen: jumlah(keluar),
      saldoAkhirSen: akhir,
      jumlahMasuk: masuk.length,
      jumlahKeluar: keluar.length,
    );
  }

  @override
  Future<List<Transaksi>> getTransaksiTerakhir(int limit) => server.request(() async {
    if (server.isEmptyScenario) return <Transaksi>[];
    final ids = (await store.rekening(_userId)).map((r) => r.id).toSet();
    return (await store.semuaTransaksi()).where((t) => ids.contains(t.rekeningId)).take(limit).toList();
  });

  @override
  Future<RekeningKoran> unduhRekeningKoran(Rekening rekening, Periode periode) => server.request(() async {
    final r = await _milikSendiri(rekening.id);
    final mutasi = await _periode(r.id, periode);
    return RekeningKoran(
      namaFile: namaFileKoran(r.nomor, periode),
      bytes: _pdf([
        'Bank Provita - Rekening Koran (DATA CONTOH)',
        '${r.nama} ${r.nomor}',
        'Periode ${tanggalApi(periode.dari)} s.d. ${tanggalApi(periode.sampai)}',
        for (final t in mutasi.take(40))
          '${tanggalApi(t.waktu)}  ${t.judul}  ${t.masuk ? '+' : '-'}${rupiahSen(t.nominalSen)}',
      ]),
    );
  });

  /// PDF satu halaman yang sah untuk data contoh.
  static Uint8List _pdf(List<String> baris) {
    final teks = baris
        .map(
          (b) => b
              .replaceAll(RegExp(r'[^\x20-\x7e]'), ' ')
              .replaceAllMapped(RegExp(r'[\\()]'), (m) => '\\${m[0]}'),
        )
        .map((b) => '($b) Tj T*')
        .join('\n');
    final isi = 'BT /F1 10 Tf 14 TL 50 790 Td\n$teks\nET';
    const halaman =
        '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Contents 4 0 R '
        '/Resources << /Font << /F1 5 0 R >> >> >>';
    final objek = [
      '<< /Type /Catalog /Pages 2 0 R >>',
      '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
      halaman,
      '<< /Length ${isi.length} >>\nstream\n$isi\nendstream',
      '<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>',
    ];
    final out = StringBuffer('%PDF-1.4\n');
    final posisi = <int>[];
    for (final (i, o) in objek.indexed) {
      posisi.add(out.length);
      out.write('${i + 1} 0 obj\n$o\nendobj\n');
    }
    final xref = out.length;
    out
      ..write('xref\n0 ${objek.length + 1}\n0000000000 65535 f \n')
      ..write(posisi.map((p) => '${'$p'.padLeft(10, '0')} 00000 n \n').join())
      ..write('trailer\n<< /Size ${objek.length + 1} /Root 1 0 R >>\nstartxref\n$xref\n%%EOF\n');
    return ascii.encode(out.toString());
  }
}
