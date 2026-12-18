# Kontrak API Nasabah

Aplikasi ini memakai API nasabah `provita-web`: **`/api/v1/nasabah/*`**, sama dengan yang dipakai
Internet Banking web (`provita-ib`). Rilis pertama **hanya baca**: tidak ada uang yang berpindah
lewat aplikasi.

Acuan utama ada di repo `provita-web`. Bila dokumen ini berbeda dengan acuan, ikuti acuan:

- `docs/openapi/nasabah.yaml` (OpenAPI, dijaga test agar sinkron dengan route dan respons);
- `docs/api-nasabah.md` (penjelasan alur dan aturan).

Dokumen ini mengikuti `provita-web` commit `b9227cd`. Semua endpoint di bawah sudah tersedia di sana
dan dipakai aplikasi; `test/e2e` menjalankannya terhadap backend lokal (lihat README), dengan kode aktivasi
wajib maupun tidak.

## Konvensi

- **Base URL:** `API_BASE_URL`, produksi `https://provita.skanida.my.id/api/v1`. Semua path di bawah
  relatif terhadap base URL. Belum ada server staging; flavor staging tetap memakai mock.
- **Header:** `Accept: application/json` di semua permintaan, **termasuk PDF**. Tanpa itu error
  validasi dijawab `302` ke halaman web.
- **Uang:** string desimal 2 digit, mis. `"1485000.00"`. Diubah ke `int` **sen** di DTO, tidak pernah lewat `double`.
- **ID:** UUID. **Waktu:** ISO 8601 dengan zona `+07:00`. **Tanggal:** `YYYY-MM-DD`.
- **Respons:** data di dalam `data`; informasi tambahan di `meta`.
- **No. HP:** boleh dikirim `08…`, `62…`, atau `+62 …`; server selalu mengembalikan `08…`.
- **Identitas login:** No. HP + password. NIS, NISN, NIP, nomor rekening, dan PIN tidak diterima.

## Autentikasi

| Method | Path | Body | Respons |
| --- | --- | --- | --- |
| POST | `/nasabah/token` | `{no_hp, password, device_name}` | `201 {data: {token, kedaluwarsa, nasabah: Me}}` |
| DELETE | `/nasabah/token` | – | `204`, token dicabut |
| GET | `/nasabah/me` | – | `200 {data: Me}` |
| PUT | `/nasabah/password` | `{password_lama, password, password_confirmation}` | `200 {message}` |
| POST | `/nasabah/akun/hapus` | `{password}` | `200 {message}` |
| PUT | `/nasabah/no-hp` | `{password, no_hp, no_hp_confirmation}` | `200 {message, data: {no_hp}}` |

Endpoint yang membutuhkan login menerima `Authorization: Bearer <token>` dari `POST /nasabah/token`.

`POST /nasabah/login` dan `POST /nasabah/logout` adalah jalur cookie untuk `provita-ib`, tidak dipakai aplikasi.

> **Jangan memakai `POST /auth/token`.** Endpoint itu untuk akun petugas (teller, bendahara, admin),
> bukan nasabah.

Contoh respons `POST /nasabah/token`:

```json
{ "data": {
  "token": "…", "kedaluwarsa": "2027-01-16T08:00:00+07:00",
  "nasabah": { "id": "uuid-nasabah", "nama": "Rizky Ramadhan", "…": "lihat Me" }
} }
```

- `device_name`: wajib, maks. 100 karakter; tampil di riwayat login.
- Token berlaku 30 hari sejak login (`IB_TOKEN_HARI` di server) dan tidak diperpanjang. Aplikasi tidak
  menulis durasi ini; token yang habis dikenali dari `401`.
- Token menjadi `401` bila kedaluwarsa, dicabut, akun dinonaktifkan, dihapus, atau direset teller, atau
  password diganti dari perangkat lain.

`Me`:

```json
{
  "id": "uuid-nasabah", "nis": "25041", "nama": "Rizky Ramadhan", "nama_panggilan": "Rizky",
  "kelas": "XII TJKT 3", "jenis_nasabah": "siswa", "nomor_rekening": ["25041"],
  "no_hp": "081234567890", "login_terakhir": "2026-11-09T11:41:00+07:00"
}
```

- `jenis_nasabah`: `siswa` | `guru` | `karyawan` | `lembaga`.
- `nis`: berisi No. nasabah bila nasabah tidak punya NIS.
- `kelas` dan `login_terakhir` bisa `null`.

Aturan password (aktivasi dan ganti password): minimal 8 karakter, mengandung huruf dan angka, tidak
sama dengan NIS, NISN, No. nasabah, nomor rekening, atau No. HP. Saat ganti password, juga tidak sama
dengan password lama. Ganti password mengeluarkan perangkat lain; perangkat ini tetap masuk.

`POST /nasabah/akun/hapus` menghapus akun login, riwayat login, dan semua token. Data nasabah, rekening,
dan transaksi tetap; nasabah bisa aktivasi lagi, juga dengan No. HP yang sama, dengan kode aktivasi baru bila diwajibkan. Password salah
dijawab `422` dengan `errors.password`. Aplikasi menampilkan `message` dari server di layar login, karena kalimat
terakhirnya bergantung pada saklar kode aktivasi.

Lupa password atau kehilangan No. HP: teller mereset akun, lalu nasabah aktivasi ulang. Tidak ada
endpoint lupa password.

## Aktivasi

Nasabah membuat akunnya sendiri, sekali, dalam dua langkah. Setelah berhasil nasabah **tidak**
otomatis login.

| Method | Path | Body | Respons |
| --- | --- | --- | --- |
| POST | `/nasabah/aktivasi/cek` | `{identitas, no_rekening, kode_aktivasi?}` | `200 {data: HasilCek}` |
| POST | `/nasabah/aktivasi` | `aktivasi_token`, data pribadi, `no_hp`, `no_hp_confirmation`, `password`, `password_confirmation`, `persetujuan` | `201 {message, data: {no_hp}}` |

- `identitas`: NISN untuk siswa; No. nasabah (`NSB-000123`, awalan boleh dihilangkan) untuk guru dan
  karyawan.
- Nasabah lembaga tidak bisa memakai Internet Banking maupun aplikasi: bila identitas + rekening cocok dengan
  nasabah lembaga, langkah 1 dijawab `422` dengan `errors.identitas` "Internet Banking dan aplikasi mobile tidak
  tersedia untuk nasabah lembaga. Hubungi teller Bank Mini.", yang ditampilkan aplikasi di bawah kolom identitas.
- `no_rekening`: salah satu rekening milik nasabah yang belum ditutup.
- `kode_aktivasi`: dari teller, lihat [Kode aktivasi](#kode-aktivasi). Aplikasi tidak mengirim field ini bila
  isiannya kosong.
- Data pribadi: sama dengan [`PUT /nasabah/profil`](#profil).
- `persetujuan`: wajib `true`.

`HasilCek`:

```json
{ "nama": "Ayu Lestari", "kelas": "X AKL 1", "jenis_nasabah": "siswa", "wajib_wali": true,
  "berlaku_sampai": "2026-11-12T09:15:00+07:00", "aktivasi_token": "…" }
```

`aktivasi_token` berlaku sampai `berlaku_sampai` (15 menit) dan sekali pakai; validasi gagal (`422`)
tidak menghanguskannya. Salah, lewat waktu, atau sudah dipakai → `403 VERIFIKASI_DIPERLUKAN`. Token ini
hanya disimpan di memori dan tidak pernah dicatat di log.

### Kode aktivasi

8 karakter dari `ABCDEFGHJKMNPQRSTUVWXYZ23456789` (tanpa I, L, O, 0, 1), ditampilkan `XXXX-XXXX`. Server
mengabaikan spasi, tanda hubung, dan besar/kecil huruf; aplikasi mengirimnya tanpa tanda hubung.

Wajib tidaknya ditentukan saklar server `IB_KODE_AKTIVASI_WAJIB` (default `false`). Aplikasi tidak mengetahui
nilainya, jadi isian boleh dikosongkan dan server yang menolak.

| Saklar | Kejadian | Respons |
| --- | --- | --- |
| `false` | Kode apa pun atau kosong | Diabaikan; perilaku dan pesan lama |
| `true` | Kosong | `422`, `errors.kode_aktivasi`; **tanpa** `sisa_percobaan` dan tidak mengurangi percobaan |
| `true` | Identitas, rekening, atau kode salah, kedaluwarsa, atau milik orang lain | `422`, `errors.identitas` yang sama untuk semua penyebab + `sisa_percobaan` |
| `true` | Identitas + rekening cocok dan akun sudah ada | `409 SUDAH_AKTIVASI` |

- Setelah akun direset teller atau dihapus nasabah, kode lama tidak berlaku; nasabah meminta kode baru.
- Kode baru dihabiskan saat langkah 2 berhasil. Bila di antaranya kode diganti teller, kedaluwarsa, atau saklar baru
  dinyalakan, langkah 2 dijawab `403 VERIFIKASI_DIPERLUKAN` dan aplikasi kembali ke langkah 1; isian data pribadi tetap ada.
- Kode yang jelas salah ketik (bukan 8 karakter, atau memuat I, L, O, 0, 1) ditolak aplikasi sebelum dikirim agar
  tidak menghabiskan percobaan.
- Kode hanya hidup di isian layar aktivasi: tidak disimpan, dan disamarkan di log.

## Profil

| Method | Path | Respons |
| --- | --- | --- |
| GET | `/nasabah/profil` | `200 {data: Profil + riwayat_login}` |
| PUT | `/nasabah/profil` | `200 {data: Profil}` tanpa `riwayat_login` |

`GET` mengembalikan `nama`, `nis`, `kelas`, `jenis_nasabah`, `no_hp`, dan field di bawah. Field data
pribadi bisa `null` bila belum diisi. `riwayat_login` berisi maksimal 10 `{waktu, perangkat, ip}`.

`PUT` hanya menyimpan field berikut. `nama`, `nis`, `kelas`, `jenis`, dan `no_hp` diabaikan bila
dikirim; No. HP diganti lewat `PUT /nasabah/no-hp`.

| Field | Aturan |
| --- | --- |
| `tempat_lahir`, `kelurahan`, `kecamatan`, `kota` | wajib, maks. 100 karakter |
| `alamat_jalan` | wajib, maks. 255 karakter |
| `tanggal_lahir` | wajib, `YYYY-MM-DD`, sebelum hari ini |
| `jenis_kelamin` | wajib, `L` / `P` |
| `rt`, `rw` | wajib, 1–3 digit |
| `kode_pos` | wajib, 5 digit |
| `email` | opsional |
| `wali_nama`, `wali_hubungan` (`ayah`/`ibu`/`wali`), `wali_hp` | wajib untuk siswa, opsional untuk lainnya |

## Rekening

| Method | Path | Respons |
| --- | --- | --- |
| GET | `/nasabah/rekening` | `200 {data: Rekening[], meta: {saldo_per}}` |
| GET | `/nasabah/rekening/{id}` | `200 {data: Rekening, meta: {saldo_per}}` |

`Rekening`:

```json
{ "id": "uuid", "no_rekening": "25041", "produk": "reguler", "nama_produk": "Tabungan Pelajar", "utama": true,
  "saldo": "455286.00", "status": "aktif", "tanggal_buka": "2026-03-11", "suku_bunga": null,
  "jatuh_tempo": null, "jangka_bulan": null, "setoran_rutin": null }
```

- Daftar juga memuat rekening yang sudah ditutup (`status = ditutup`).
- `produk`: `reguler` | `berjangka` | `deposito`; saat ini semuanya `reguler`.
- `status`: `aktif` | `jatuh_tempo` (belum dipakai) | `ditutup`.
- `suku_bunga`: persen per tahun sebagai string (`"3.50"`) atau `null`.
- `jatuh_tempo`, `jangka_bulan`, `setoran_rutin`: selalu `null` untuk saat ini.
- Rekening yang tidak ada **atau** milik nasabah lain sama-sama dijawab `404`.
- `utama`: `true` untuk rekening utama; dipilih lebih dulu di beranda.

## Mutasi

| Method | Path | Query | Respons |
| --- | --- | --- | --- |
| GET | `/nasabah/rekening/{id}/mutasi` | `dari`, `sampai`, `jenis`, `kategori`, `q`, `page`, `per_page` | `200 {data: Transaksi[], meta, ringkasan}` |
| GET | `/nasabah/rekening/{id}/mutasi.pdf` | `dari`, `sampai` | `200 application/pdf` (rekening koran) |
| GET | `/nasabah/mutasi/terakhir` | `limit` (default 5, maks. 20) | `200 {data: Transaksi[]}` + `rekening_id` per baris |

- `dari`, `sampai`: `YYYY-MM-DD`, **keduanya termasuk**, rentang maksimal 3 bulan. Default: 3 bulan
  terakhir sampai hari ini.
- `jenis`: `masuk` | `keluar`. `per_page`: default 25, maksimal 100. Urutan terbaru dulu.
- `q`: maks. 100 karakter, mencari di keterangan atau no. referensi; `%` dan `_` dicari apa adanya.
- `no_referensi` **tidak unik**; pakai `id` sebagai kunci.
- PDF memuat seluruh transaksi periode, tanpa filter dan paginasi. Error tetap berformat JSON.

```json
{
  "data": [{
    "id": "uuid", "no_referensi": "0F3A9C21", "waktu": "2026-11-11T12:56:00+07:00",
    "jenis": "masuk", "kategori": "setoran_tunai", "keterangan": "Setoran tunai",
    "nominal": "200000.00", "saldo_setelah": "2562770.00", "petugas": "Dewi Lestari", "loket": null
  }],
  "meta": { "current_page": 1, "per_page": 25, "total": 23, "last_page": 1,
            "dari": "2026-08-11", "sampai": "2026-11-11" },
  "ringkasan": { "saldo_awal": "1842085.00", "total_masuk": "1396685.00", "total_keluar": "676000.00",
                 "saldo_akhir": "2562770.00", "jumlah_masuk": 12, "jumlah_keluar": 11 }
}
```

- `nominal` selalu positif; arahnya ada di `jenis`.
- `kategori`: `setoran_tunai` | `penarikan_tunai` | `biaya_admin` | `bunga` | `pindah_buku` |
  `penutupan` | `koreksi`.
- `petugas`: `"Sistem"` untuk transaksi otomatis; bisa `null`. `loket`: selalu `null` untuk saat ini.
- `ringkasan` dihitung untuk seluruh periode, tidak terpengaruh `jenis`, `kategori`, `q`, maupun
  paginasi. Tidak ada endpoint ringkasan terpisah.

## Error

| HTTP | Body | Tindakan aplikasi |
| --- | --- | --- |
| `401` | `{message}` | Sesi/token tidak berlaku, akun nonaktif atau direset → ke Login |
| `403` | `{message, kode: "VERIFIKASI_DIPERLUKAN"}` | Verifikasi aktivasi tidak ada atau lewat 15 menit → ulang langkah 1 |
| `404` | `{message}` | Data tidak ada atau bukan milik nasabah |
| `409` | `{message, kode: "SUDAH_AKTIVASI"}` | Sudah punya akun → ke Login |
| `419` | `{message}` | Hanya jalur cookie; aplikasi dengan token seharusnya tidak menerimanya |
| `422` | `{message, errors: {field: [pesan]}}` | Tampilkan pesan per field |
| `429` | `{message}` + header `Retry-After` (detik) | Hitung mundur sebelum mencoba lagi |
| `5xx` | – | Pesan gangguan server |

- Login dan `aktivasi/cek` yang gagal menambahkan `sisa_percobaan` pada `422`, dan `retry_after`
  pada `429`. `sisa_percobaan` mengikuti batas yang paling dekat habis.
- `429` karena terlalu sering salah password saat ini juga membawa `retry_after`; `429` dari batas permintaan umum
  hanya membawa header. `retry_after` bisa sampai 3600 detik, jadi hitung mundur ditulis dalam menit dan detik.
- Pesan gagal login dan cek aktivasi sengaja sama untuk semua penyebab.

Batas permintaan:

| Endpoint | Batas |
| --- | --- |
| Login | 5 gagal per menit per No. HP + IP, dan 20 gagal per 60 menit per No. HP dari semua IP |
| `aktivasi/cek` | 5 gagal per menit per identitas + IP; saat kode wajib juga 15 gagal per 5 menit per identitas |
| Salah password saat ini (`password`, `no-hp`, `akun/hapus`, dihitung bersama) | 20 per 60 menit per akun |
| `aktivasi`, `password`, `no-hp`, `akun/hapus`, `mutasi.pdf` | 10 per menit |
| Semua endpoint yang membutuhkan login | 60 per menit per akun |

## Tidak didukung di rilis pertama

Backend belum punya endpoint nasabah untuk fitur berikut. Kodenya tetap
ada di balik `FeatureFlags`: mati di rilis ini dan hanya menyala dengan `ENABLE_SIMULASI=true` di mode mock.

| Fitur | Keterangan |
| --- | --- |
| **QRIS** (bayar, QR Saya) | Proyek terpisah; QRIS sungguhan membutuhkan penyelenggara berizin Bank Indonesia |
| **Transfer** | Proyek terpisah; perlu PIN transaksi, idempotency, jurnal, dan limit |
| **Limit** harian | Tidak relevan selama aplikasi hanya baca |
| **Notifikasi** | Direncanakan setelah rilis stabil |
| **Perangkat** (daftar dan cabut) | Direncanakan setelah rilis stabil; sementara lihat `riwayat_login` |
| **Pengumuman** | Direncanakan setelah rilis stabil |

PIN (`/pin/ubah`, `/pin/verifikasi`) dan pengaturan simulasi pinjaman (`/pinjaman/pengaturan`) dari
kontrak lama juga tidak ada di backend.

## Pemetaan ke model aplikasi

Dilakukan di `core/dto`, dipakai bersama oleh sumber API dan mock:

| Backend | Aplikasi |
| --- | --- |
| `Me`, `Profil` | `Nasabah`, `ProfilNasabah` |
| `jenis_nasabah`, `produk`, `status`, `kategori` | enum; nilai baru yang belum dikenal menjadi `lainnya`, aplikasi tidak gagal |
| Uang `"1485000.00"` | `int` sen, mis. `148500000` (`saldoSen`, `nominalSen`) |
| `no_rekening`, `nama_produk` | `Rekening.nomor`, `Rekening.nama` |
| `jenis` (masuk/keluar), `no_referensi` | `Transaksi.arah`, `Transaksi.referensi` |
| `errors`, `kode`, `sisa_percobaan`, `retry_after` | `Failure.fieldErrors`, `.kode`, `.sisaPercobaan`, `.retryAfter` |
