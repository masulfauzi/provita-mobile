# Kontrak API yang Ditiru Mock

Base URL: `API_BASE_URL` (mis. `https://bankprovita.smkn2semarang.sch.id/api/v1`).
Semua endpoint selain login membutuhkan header `Authorization: Bearer <token>` (Laravel Sanctum).
Respons mengikuti Laravel API Resource: data di dalam `{"data": ...}`, daftar berhalaman
menyertakan `meta.current_page` & `meta.last_page`. Uang selalu bilangan bulat rupiah.

Status di kolom terakhir:
- **Ada** — sudah tersedia di `provita-web`.
- **Rencana** — direncanakan di backend, bentuk mengikuti tabel ini.
- **Belum ada di backend** — hanya berjalan dengan data mock; butuh keputusan sekolah.

## Autentikasi

| Method | Path | Body / Query | Respons | Status |
| --- | --- | --- | --- | --- |
| POST | `/auth/token` | `username` (NIS/NIP/no. rekening), `password` (PIN), `device_name` | `201 {token, user}`; `422` bila salah | **Ada** |
| DELETE | `/auth/token` | – | `204` | **Ada** |
| GET | `/auth/user` | – | `{id, username, name}` | **Ada** (dipakai sementara) |
| GET | `/me` | – | `Nasabah` | Rencana |

> Issue #3 menyebut `POST /auth/logout`; backend saat ini memakai `DELETE /auth/token`, dan aplikasi
> mengikuti backend.

`Nasabah`:

```json
{
  "id": "nsb-004821", "nama": "Ahmad Faiz Pratama", "peran": "siswa",
  "nomor_nasabah": "NSB-004821", "nomor_induk": "0075849201",
  "sekolah": "SMK Negeri 2 Semarang", "kelas": "X RPL 1", "tanggal_lahir": "2009-03-14"
}
```

## Rekening & mutasi

| Method | Path | Body / Query | Respons | Status |
| --- | --- | --- | --- | --- |
| GET | `/rekening` | – | `Rekening[]` (multi rekening per nasabah) | Rencana |
| GET | `/rekening/{id}` | – | `Rekening` | Rencana |
| GET | `/rekening/{id}/mutasi` | `from`, `to` (YYYY-MM-DD), `jenis` (`masuk`/`keluar`), `kategori` (`qris`/`transfer`/`kasir`), `q`, `page`, `per_page` | `Transaksi[]` + `meta` | Rencana |
| GET | `/rekening/{id}/mutasi/ringkasan` | `from`, `to` | `{pemasukan, pengeluaran}` | Usulan |
| GET | `/mutasi/terakhir` | `limit` | `Transaksi[]` lintas rekening | Usulan |

`Rekening`:

```json
{ "id": "rek-01", "nomor": "0075849201", "nama": "Tabungan Siswa Utama",
  "jenis": "reguler", "saldo": 1485000, "utama": true, "label": "Utama", "keterangan": null }
```

`jenis`: `reguler` | `berjangka` | `deposito`. Hanya `reguler` yang boleh dipakai bayar/transfer.

`Transaksi`:

```json
{ "id": "t0001", "rekening_id": "rek-01", "judul": "Kantin Bu Sri",
  "keterangan": "Makan siang nasi rames", "waktu": "2024-10-28T09:45:12+07:00",
  "nominal": 15000, "arah": "keluar", "kategori": "qris", "status": "berhasil",
  "referensi": "TRX-QRS-20241028-094582", "label": "QRIS", "metode": "QRIS Dinamis Bank Provita",
  "pihak": "Kantin Bu Sri (SMK 2)", "biaya": 0, "catatan": "Makan siang nasi rames + es teh" }
```

## Beranda

| Method | Path | Respons | Status |
| --- | --- | --- | --- |
| GET | `/pengumuman` | `{id, judul, isi, tebal?}[]` | Usulan |

## Notifikasi

| Method | Path | Body | Status |
| --- | --- | --- | --- |
| GET | `/notifikasi` | – | Rencana |
| PATCH | `/notifikasi/{id}/dibaca` | `{dibaca: bool}` | Rencana |
| PATCH | `/notifikasi/dibaca-semua` | – | Usulan |
| DELETE | `/notifikasi/{id}` | – | Usulan |

`Notifikasi`: `{id, kategori: transaksi|info, jenis: setoran|qris|transfer_masuk|spp|pengumuman|keamanan|promo, label, judul, isi, waktu, dibaca, aksi?}`.

## Keamanan

| Method | Path | Body | Status |
| --- | --- | --- | --- |
| POST | `/pin/ubah` | `{pin_lama, pin_baru}` | Rencana |
| POST | `/pin/verifikasi` | `{pin}` | Usulan |
| GET | `/perangkat` | – → `{id, nama, jenis, lokasi, terakhir_aktif, perangkat_ini}[]` | Rencana |
| DELETE | `/perangkat/{id}` | – | Rencana |
| DELETE | `/perangkat?kecuali=ini` | – | Usulan |
| GET / PUT | `/limit-harian` | `{limit}` | **Belum ada di backend** |

## QRIS & transfer — *belum ada di backend*

Membuka layanan QRIS sungguhan membutuhkan kerja sama dengan penyelenggara jasa pembayaran
berizin Bank Indonesia. Endpoint berikut hanya usulan agar `QrisRemoteSource` siap:

| Method | Path | Body | Respons |
| --- | --- | --- | --- |
| POST | `/qris/inquiry` | `{payload}` | `MerchantInfo {nmid, nama, lokasi, kategori, resmi}` |
| GET | `/qris/kode/{kode}` | – | `{payload}` |
| POST | `/qris/bayar` | `{payload, rekening_id, nominal, catatan, pin, biometrik}` | `{referensi, waktu, nominal, biaya, saldo_akhir}` |

Transfer antarsiswa (QR Saya) memakai payload internal `bankprovita://transfer?rek=&nama=&nominal=`
dan belum memiliki endpoint.

## Pinjaman

| Method | Path | Respons | Status |
| --- | --- | --- | --- |
| GET | `/pinjaman/pengaturan` | `{plafon_min, plafon_max, plafon_step, plafon_default, tenor_bulan[], tenor_default, jasa_persen_per_tahun, biaya_admin, tujuan[], kontak}` | Usulan |

Rumus simulasi: angsuran = plafon / tenor + plafon × jasa% / 12 (jasa flat per bulan), selaras
dengan aturan pinjaman backend.

## Pemetaan error

| HTTP | `FailureType` | Pesan |
| --- | --- | --- |
| timeout | `timeout` | Server terlalu lama merespons… |
| tanpa koneksi | `network` | Koneksi terputus… |
| 401 | `unauthorized` | Sesi berakhir… (logout otomatis) |
| 403 / 404 / 422 | `unauthorized` / `notFound` / `validation` | `message` dari server bila ada |
| 5xx | `server` | Server Bank Provita sedang bermasalah (kode)… |
