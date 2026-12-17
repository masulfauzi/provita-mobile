import 'package:freezed_annotation/freezed_annotation.dart';

part 'rekening.freezed.dart';

/// Produk simpanan dari backend (`produk`).
enum JenisRekening {
  reguler('Tabungan Reguler'),
  berjangka('Tabungan Berjangka'),
  deposito('Deposito'),
  lainnya('Rekening');

  new(this.label);
  final String label;

  static JenisRekening fromKode(Object? kode) =>
      values.firstWhere((j) => j.name == kode, orElse: () => JenisRekening.lainnya);
}

/// Status rekening dari backend (`status`).
enum StatusRekening {
  aktif('aktif', 'Aktif'),
  jatuhTempo('jatuh_tempo', 'Jatuh tempo'),
  ditutup('ditutup', 'Ditutup'),
  lainnya('', 'Tidak diketahui');

  new(this.kode, this.label);
  final String kode;
  final String label;

  static StatusRekening fromKode(Object? kode) =>
      values.firstWhere((s) => s.kode == kode, orElse: () => StatusRekening.lainnya);
}

@freezed
abstract class Rekening with _$Rekening {
  const factory({
    required String id,
    required String nomor,
    required String nama,
    required JenisRekening jenis,

    /// Saldo dalam **sen** (int, tidak pernah double).
    required int saldoSen,
    @Default(StatusRekening.aktif) StatusRekening status,
    @Default(false) bool utama,
    DateTime? tanggalBuka,

    /// Persen per tahun apa adanya dari server, mis. "3.50".
    String? sukuBunga,
    DateTime? jatuhTempo,
  }) = _Rekening;

  const new _();

  /// Saldo rupiah utuh (sen dibuang); hanya untuk simulasi QRIS.
  int get saldo => saldoSen ~/ 100;

  bool get ditutup => status == StatusRekening.ditutup;
  bool get aktif => !ditutup;

  /// Deposito & tabungan berjangka tidak boleh dipakai bayar/transfer.
  bool get bisaBayar => status == StatusRekening.aktif && jenis == JenisRekening.reguler;

  String get labelSaldo => ditutup ? 'Saldo terakhir' : 'Saldo';
}

extension DaftarRekening on List<Rekening> {
  /// Rekening utama yang masih aktif, lalu rekening aktif pertama, lalu apa pun.
  Rekening? get pilihanAwal =>
      where((r) => r.utama && r.aktif).firstOrNull ?? where((r) => r.aktif).firstOrNull ?? firstOrNull;

  /// Utama lebih dulu, rekening tertutup paling akhir; urutan server dipertahankan.
  List<Rekening> get terurut => [
    ...where((r) => r.aktif && r.utama),
    ...where((r) => r.aktif && !r.utama),
    ...where((r) => r.ditutup),
  ];
}
