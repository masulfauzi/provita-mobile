# Kontrak API Nasabah

Aplikasi ini memakai API nasabah `provita-web`: **`/api/v1/nasabah/*`**, sama dengan yang dipakai
Internet Banking web (`provita-ib`). Rilis pertama **hanya baca**: tidak ada uang yang berpindah
lewat aplikasi.

Acuan utama ada di repo `provita-web`. Bila dokumen ini berbeda dengan acuan, ikuti acuan:

- `docs/openapi/nasabah.yaml` (OpenAPI, dijaga test agar sinkron dengan route dan respons);
- `docs/api-nasabah.md` (penjelasan alur dan aturan).

Dokumen ini disusun dari `provita-web` commit `b9fb40f`.

| Status | Arti |
| --- | --- |
| **Ada** | Sudah tersedia di `provita-web` |
| **Tahap 1 (belum dirilis)** | Sudah disepakati, belum ada di backend; bentuknya bisa disesuaikan saat dikerjakan |

> **Kode aplikasi belum mengikuti kontrak ini.** `*RemoteSource` masih memakai kontrak lama
> (`/auth/token`, `/me`, `/rekening`, …) dan baru disesuaikan di Tahap 2. Sampai saat itu
> `DATA_SOURCE=api` belum bisa dipakai. Lihat [Pemetaan ke model aplikasi](#pemetaan-ke-model-aplikasi).

## Konvensi

- **Base URL:** `API_BASE_URL`, produksi `https://provita.skanida.my.id/api/v1`. Semua path di bawah
  relatif terhadap base URL. Belum ada server staging; flavor staging tetap memakai mock.
- **Header:** `Accept: application/json`.
- **Uang:** string desimal 2 digit, mis. `"1485000.00"`. Ubah ke `int` rupiah di DTO, jangan lewat `double`.
- **ID:** UUID. **Waktu:** ISO 8601 dengan zona `+07:00`. **Tanggal:** `YYYY-MM-DD`.
- **Respons:** data di dalam `data`; informasi tambahan di `meta`.
- **No. HP:** boleh dikirim `08…`, `62…`, atau `+62 …`; server selalu mengembalikan `08…`.
- **Identitas login:** No. HP + password. NIS, NISN, NIP, nomor rekening, dan PIN tidak diterima.

## Autentikasi

| Method | Path | Body | Respons | Status |
| --- | --- | --- | --- | --- |
| POST | `/nasabah/token` | `{no_hp, password, device_name}` | `201 {data: {token, kedaluwarsa, nasabah: Me}}` | **Tahap 1 (belum dirilis)** |
| DELETE | `/nasabah/token` | – | `204`, token dicabut | **Tahap 1 (belum dirilis)** |
| GET | `/nasabah/me` | – | `200 {data: Me}` | **Ada** |
| PUT | `/nasabah/password` | `{password_lama, password, password_confirmation}` | `200 {message}` | **Ada** |
| PUT | `/nasabah/no-hp` | `{password, no_hp, no_hp_confirmation}` | `200 {message, data: {no_hp}}` | **Ada** |

**Saat ini** endpoint nasabah hanya menerima cookie sesi (Sanctum mode SPA): tanpa sesi, login dan
aktivasi dijawab `419`, endpoint lain `401`. **Mulai Tahap 1** endpoint yang membutuhkan login juga
menerima `Authorization: Bearer <token>` dari `POST /nasabah/token`. Aplikasi memakai token, bukan cookie.

`POST /nasabah/login` dan `POST /nasabah/logout` adalah jalur cookie untuk `provita-ib`, tidak dipakai aplikasi.

> **Jangan memakai `POST /auth/token`.** Endpoint itu untuk akun petugas (teller, bendahara, admin),
> bukan nasabah.

Contoh respons `POST /nasabah/token` (Tahap 1):

```json
{ "data": {
  "token": "…", "kedaluwarsa": "2027-01-16T08:00:00+07:00",
  "nasabah": { "id": "uuid-nasabah", "nama": "Rizky Ramadhan", "…": "lihat Me" }
} }
```

Masa berlaku token belum ditetapkan; pakai nilai `kedaluwarsa`, jangan menulis durasi tetap di aplikasi.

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

Lupa password atau kehilangan No. HP: teller mereset akun, lalu nasabah aktivasi ulang. Tidak ada
endpoint lupa password.

## Aktivasi

Nasabah membuat akunnya sendiri, sekali, dalam dua langkah. Setelah berhasil nasabah **tidak**
otomatis login.

| Method | Path | Body | Respons | Status |
| --- | --- | --- | --- | --- |
| POST | `/nasabah/aktivasi/cek` | `{identitas, no_rekening}` | `200 {data: HasilCek}` | **Ada** (hanya dengan sesi cookie) |
| POST | `/nasabah/aktivasi` | data pribadi + `no_hp`, `no_hp_confirmation`, `password`, `password_confirmation`, `persetujuan` | `201 {message, data: {no_hp}}` | **Ada** (hanya dengan sesi cookie) |
| – | keduanya, tanpa sesi | `aktivasi_token`, lihat di bawah | – | **Tahap 1 (belum dirilis)** |

- `identitas`: NISN untuk siswa; No. nasabah (`NSB-000123`, awalan boleh dihilangkan) untuk guru,
  karyawan, dan lembaga.
- `no_rekening`: salah satu rekening milik nasabah yang belum ditutup.
- Data pribadi: sama dengan [`PUT /nasabah/profil`](#profil).
- `persetujuan`: wajib `true`.

`HasilCek`:

```json
{ "nama": "Ayu Lestari", "kelas": "X AKL 1", "jenis_nasabah": "siswa", "wajib_wali": true,
  "berlaku_sampai": "2026-11-12T09:15:00+07:00" }
```

**Tahap 1 (belum dirilis):** untuk klien tanpa sesi, `aktivasi/cek` juga mengembalikan
`data.aktivasi_token`. Aplikasi mengirimnya kembali sebagai `aktivasi_token` di body
`POST /nasabah/aktivasi`, sebelum `berlaku_sampai` (15 menit). Simpan di memori saja dan jangan dicatat di log.

## Profil

| Method | Path | Respons | Status |
| --- | --- | --- | --- |
| GET | `/nasabah/profil` | `200 {data: Profil + riwayat_login}` | **Ada** |
| PUT | `/nasabah/profil` | `200 {data: Profil}` tanpa `riwayat_login` | **Ada** |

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

| Method | Path | Respons | Status |
| --- | --- | --- | --- |
| GET | `/nasabah/rekening` | `200 {data: Rekening[], meta: {saldo_per}}` | **Ada** |
| GET | `/nasabah/rekening/{id}` | `200 {data: Rekening, meta: {saldo_per}}` | **Ada** |

`Rekening`:

```json
{ "id": "uuid", "no_rekening": "25041", "produk": "reguler", "nama_produk": "Tabungan Pelajar",
  "saldo": "455286.00", "status": "aktif", "tanggal_buka": "2026-03-11", "suku_bunga": null,
  "jatuh_tempo": null, "jangka_bulan": null, "setoran_rutin": null }
```

- Daftar juga memuat rekening yang sudah ditutup (`status = ditutup`).
- `produk`: `reguler` | `berjangka` | `deposito`; saat ini semuanya `reguler`.
- `status`: `aktif` | `jatuh_tempo` (belum dipakai) | `ditutup`.
- `suku_bunga`: persen per tahun sebagai string (`"3.50"`) atau `null`.
- `jatuh_tempo`, `jangka_bulan`, `setoran_rutin`: selalu `null` untuk saat ini.
- Rekening yang tidak ada **atau** milik nasabah lain sama-sama dijawab `404`.
- **Tahap 1 (belum dirilis):** field boolean `utama`, penanda rekening utama.

## Mutasi

| Method | Path | Query | Respons | Status |
| --- | --- | --- | --- | --- |
| GET | `/nasabah/rekening/{id}/mutasi` | `dari`, `sampai`, `jenis`, `page`, `per_page` | `200 {data: Transaksi[], meta, ringkasan}` | **Ada** |
| GET | `/nasabah/rekening/{id}/mutasi` | tambahan `q` (cari) dan `kategori` | sama | **Tahap 1 (belum dirilis)** |
| GET | `/nasabah/rekening/{id}/mutasi.pdf` | `dari`, `sampai` | `200 application/pdf` (rekening koran) | **Ada** |
| GET | `/nasabah/mutasi/terakhir` | `limit` | transaksi terbaru lintas rekening | **Tahap 1 (belum dirilis)** |

- `dari`, `sampai`: `YYYY-MM-DD`, **keduanya termasuk**, rentang maksimal 3 bulan. Default: 3 bulan
  terakhir sampai hari ini.
- `jenis`: `masuk` | `keluar`. `per_page`: default 25, maksimal 100. Urutan terbaru dulu.
- Sebelum Tahap 1, `q` dan `kategori` diabaikan server **tanpa error**: hasilnya tidak tersaring.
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
- `ringkasan` dihitung untuk seluruh periode, tidak terpengaruh `jenis` maupun paginasi. Tidak ada
  endpoint ringkasan terpisah.
- Bentuk lengkap respons `/nasabah/mutasi/terakhir` (termasuk penanda rekening tiap transaksi) belum
  ditetapkan; dipastikan di Tahap 1.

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
  pada `429`. `429` dari endpoint lain hanya membawa header.
- Pesan gagal login dan cek aktivasi sengaja sama untuk semua penyebab.

Batas permintaan:

| Endpoint | Batas |
| --- | --- |
| Login | 5 gagal per menit per No. HP + IP |
| `aktivasi/cek` | 5 gagal per menit per identitas + IP |
| `aktivasi`, `password`, `no-hp`, `mutasi.pdf` | 10 per menit |
| Semua endpoint yang membutuhkan login | 60 per menit per akun |

## Tidak didukung di rilis pertama

Backend belum punya endpoint nasabah untuk fitur berikut. Layarnya hanya berjalan dengan data mock dan
harus disembunyikan di mode API (Tahap 2).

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

Pekerjaan Tahap 2, dilakukan di DTO `data/sources`:

| Hal | Kontrak lama (kode sekarang) | Backend |
| --- | --- | --- |
| Login | `POST /auth/token` `{username, password, device_name}` | `POST /nasabah/token` `{no_hp, password, device_name}` |
| Profil login | `GET /me` | `GET /nasabah/me`, atau `nasabah` di respons token |
| Peran | `peran`: siswa, guru | `jenis_nasabah`: siswa, guru, karyawan, lembaga |
| Rekening | `nomor`, `nama`, `jenis`, `aktif` | `no_rekening`, `nama_produk`, `produk`, `status` |
| Uang | `int` | string `"1485000.00"` |
| Rentang mutasi | `from`, `to` | `dari`, `sampai` |
| Arah | `arah` | `jenis` |
| Referensi | `referensi` | `no_referensi` |
| Kategori | qris, transfer, kasir | tujuh kategori di atas |
| Ringkasan | `/rekening/{id}/mutasi/ringkasan` | `ringkasan` di respons mutasi |
| Transaksi terakhir | `/mutasi/terakhir` | `/nasabah/mutasi/terakhir` (Tahap 1) |
