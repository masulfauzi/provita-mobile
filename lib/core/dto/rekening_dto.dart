import 'package:bank_provita/core/accounts/accounts_repository.dart';
import 'package:bank_provita/core/dto/json_read.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';

Rekening rekeningFromJson(Map<String, dynamic> json) {
  final jenis = JenisRekening.fromKode(json['produk']);
  return Rekening(
    id: json.teks('id'),
    nomor: json.teks('no_rekening'),
    nama: json.teksAtauNull('nama_produk') ?? jenis.label,
    jenis: jenis,
    saldoSen: json.sen('saldo'),
    status: StatusRekening.fromKode(json['status']),
    utama: json['utama'] == true,
    tanggalBuka: json.tanggalAtauNull('tanggal_buka'),
    sukuBunga: json.teksAtauNull('suku_bunga'),
    jatuhTempo: json.tanggalAtauNull('jatuh_tempo'),
  );
}

/// [rekeningId] diisi untuk mutasi per rekening; `mutasi/terakhir` membawa
/// `rekening_id` sendiri.
Transaksi transaksiFromJson(Map<String, dynamic> json, {String? rekeningId}) => Transaksi(
  id: json.teks('id'),
  rekeningId: rekeningId ?? json.teks('rekening_id'),
  waktu: json.waktu('waktu'),
  nominalSen: json.sen('nominal'),
  arah: switch (json['jenis']) {
    'masuk' => ArahTransaksi.masuk,
    'keluar' => ArahTransaksi.keluar,
    // Arah menentukan tanda uang, jadi tidak boleh ditebak.
    final v => throw FormatException('Jenis transaksi tidak dikenal: $v'),
  },
  kategori: KategoriTransaksi.fromKode(json['kategori']),
  referensi: json.teksAtauNull('no_referensi') ?? '-',
  keterangan: json.teksAtauNull('keterangan') ?? '',
  saldoSetelahSen: json['saldo_setelah'] == null ? null : json.sen('saldo_setelah'),
  petugas: json.teksAtauNull('petugas'),
);

RingkasanMutasi ringkasanFromJson(Map<String, dynamic> json) => RingkasanMutasi(
  saldoAwalSen: json.sen('saldo_awal'),
  totalMasukSen: json.sen('total_masuk'),
  totalKeluarSen: json.sen('total_keluar'),
  saldoAkhirSen: json.sen('saldo_akhir'),
  jumlahMasuk: json.bulatAtauNull('jumlah_masuk') ?? 0,
  jumlahKeluar: json.bulatAtauNull('jumlah_keluar') ?? 0,
);

/// Respons lengkap `GET /nasabah/rekening/{id}/mutasi`.
MutasiPage mutasiPageFromJson(Map<String, dynamic> body, {required String rekeningId}) {
  final meta = body.objek('meta');
  final page = meta.bulatAtauNull('current_page') ?? 1;
  final items = body.daftar('data');
  return MutasiPage(
    items: [for (final t in items) transaksiFromJson(t, rekeningId: rekeningId)],
    page: page,
    hasMore: page < (meta.bulatAtauNull('last_page') ?? page),
    total: meta.bulatAtauNull('total') ?? items.length,
    ringkasan: ringkasanFromJson(body.objek('ringkasan')),
  );
}
