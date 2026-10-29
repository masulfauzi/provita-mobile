/// Skenario simulasi data mock (sesuai mode uji di template Stitch).
enum MockScenario {
  normal('Normal', 'Semua permintaan berhasil'),
  saldoKurang('Saldo Kurang', 'Pembayaran QRIS ditolak karena saldo tidak cukup'),
  koneksiError('Koneksi Error', 'Semua permintaan gagal seperti internet terputus'),
  qrInvalid('QR Invalid', 'Setiap QR yang dipindai dianggap tidak dikenali'),
  kosong('Kosong', 'Daftar transaksi & notifikasi kosong');

  new(this.label, this.description);
  final String label;
  final String description;

  static MockScenario fromName(String? name) =>
      values.firstWhere((s) => s.name == name, orElse: () => normal);
}
