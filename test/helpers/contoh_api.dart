/// Respons `provita-web` yang disalin dari OpenAPI / server sungguhan.
const meJson = <String, dynamic>{
  'id': '01a281b2-b701-7114-ac6c-263274f8824c',
  'nis': '25041',
  'nama': 'Rizky Ramadhan',
  'nama_panggilan': 'Rizky',
  'kelas': 'XII TJKT 3',
  'jenis_nasabah': 'siswa',
  'nomor_rekening': ['25041'],
  'no_hp': '081234567890',
  'login_terakhir': '2026-11-09T11:41:00+07:00',
};

const tokenJson = <String, dynamic>{
  'data': {'token': '12|rahasia', 'kedaluwarsa': '2027-01-16T08:00:00+07:00', 'nasabah': meJson},
};

const rekeningJson = <String, dynamic>{
  'id': 'rek-a',
  'no_rekening': '25041',
  'produk': 'reguler',
  'nama_produk': 'Tabungan Pelajar',
  'utama': true,
  'saldo': '455286.50',
  'status': 'aktif',
  'tanggal_buka': '2026-03-11',
  'suku_bunga': null,
  'jatuh_tempo': null,
  'jangka_bulan': null,
  'setoran_rutin': null,
};

const transaksiJson = <String, dynamic>{
  'id': 'trx-1',
  'no_referensi': '0F3A9C21',
  'waktu': '2026-11-11T00:56:00+07:00',
  'jenis': 'masuk',
  'kategori': 'setoran_tunai',
  'keterangan': 'Setoran tunai',
  'nominal': '200000.00',
  'saldo_setelah': '2562770.00',
  'petugas': 'Dewi Lestari',
  'loket': null,
};

const mutasiJson = <String, dynamic>{
  'data': [transaksiJson],
  'meta': {
    'current_page': 1,
    'per_page': 1,
    'total': 2,
    'last_page': 2,
    'dari': '2026-08-11',
    'sampai': '2026-11-11',
  },
  'ringkasan': {
    'saldo_awal': '1842085.00',
    'total_masuk': '1396685.00',
    'total_keluar': '676000.00',
    'saldo_akhir': '2562770.00',
    'jumlah_masuk': 12,
    'jumlah_keluar': 11,
  },
};

const profilJson = <String, dynamic>{
  'nama': 'Rizky Ramadhan',
  'nis': '25041',
  'kelas': 'XII TJKT 3',
  'jenis_nasabah': 'siswa',
  'tempat_lahir': 'Semarang',
  'tanggal_lahir': '2008-03-14',
  'jenis_kelamin': 'L',
  'alamat_jalan': 'Jl. Sidodadi Barat No. 8',
  'rt': '003',
  'rw': '005',
  'kelurahan': 'Karangkidul',
  'kecamatan': 'Semarang Tengah',
  'kota': 'Kota Semarang',
  'kode_pos': '50136',
  'no_hp': '081234567890',
  'email': null,
  'wali_nama': 'Slamet Riyadi',
  'wali_hubungan': 'ayah',
  'wali_hp': '081298765432',
  'riwayat_login': [
    {'waktu': '2026-11-11T18:41:00+07:00', 'perangkat': 'Chrome · Android', 'ip': '10.10.2.15'},
    {'waktu': '2026-11-10T18:41:00+07:00', 'perangkat': null, 'ip': null},
  ],
};
