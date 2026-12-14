# Design System Bank Provita — Panduan Flutter

Dokumen ini adalah acuan tampilan untuk aplikasi mobile (Flutter) Internet Banking Bank Provita. Tujuannya agar aplikasi mobile tampil sama dengan versi web.

Sumber nilai di web:
- `src/core/theme/main.css` (token warna, tipografi, radius, bayangan);
- `src/core/theme/preset.js` (tema PrimeVue).

Kalau salah satu nilai berubah di web, ubah juga di sini.

Bahasa antarmuka: **Bahasa Indonesia**. Nada: tenang, jelas, dan meyakinkan, sesuai aplikasi keuangan.

---

## 1. Prinsip

1. **Pakai token, bukan hex.** Widget tidak boleh menulis `Color(0xFF...)` langsung. Selalu ambil dari kelas `Warna` (bagian 9).
2. **Warna punya arti.** Jangan memakai warna semantik hanya untuk hiasan.
   - Hijau berarti uang masuk atau status aktif.
   - Merah berarti uang keluar atau error.
   - Oranye berarti peringatan, jatuh tempo, atau produk Deposito.
3. **Angka harus rapi.** Semua nominal, nomor rekening, dan jam memakai **angka tabular**, supaya lebar tiap digit sama dan kolom angka sejajar.
4. **Kartu putih bergaris tipis.** Bayangannya sangat halus. Latar layar abu-abu kebiruan yang sangat terang (`canvas`).
5. **Privasi.** Saldo bisa disembunyikan (`Rp ••••••`). Nomor rekening boleh disamarkan (`•••039`).
6. **Aksesibilitas.** Kontras teks minimal WCAG AA (4,5:1). Area sentuh minimal 48×48. Ikon yang hanya hiasan diberi `excludeFromSemantics`.

---

## 2. Warna

### 2.1 Warna merek (biru laut – biru langit)

| Token | Hex | Dipakai untuk |
|---|---|---|
| `primary` | `#0369A1` | tombol utama, tautan, tab aktif, avatar |
| `primaryHover` | `#075985` | tombol saat ditekan (*pressed overlay*), awal gradien saldo |
| `primaryActive` | `#0C4A6E` | tekanan kuat |
| `primaryContainer` | `#082F49` | laut dalam: kartu saldo, panel gelap, akhir gradien |
| `onPrimary` | `#FFFFFF` | teks atau ikon di atas `primary` |
| `onPrimaryContainer` | `#BAE6FD` | label kecil di atas kartu saldo |
| `primarySoft` | `#F0F9FF` | latar info lembut, latar layar login |
| `primarySoftStrong` | `#E0F2FE` | latar ikon, indikator tab aktif di bottom nav, badge "utama" |
| `aksen` | `#38BDF8` | biru langit: titik logo, cahaya dekoratif, titik "Total saldo" |

### 2.2 Warna semantik

| Token | Hex | Dipakai untuk |
|---|---|---|
| `success` | `#10B981` | indikator kekuatan password "kuat", progres |
| `successInk` | `#047857` | **teks** nominal masuk (`+Rp`), teks status Aktif |
| `successSoft` | `#ECFDF5` | latar ikon transaksi masuk |
| `danger` | `#F43F5E` | indikator password "lemah" |
| `dangerInk` | `#BE123C` | **teks** nominal keluar (`−Rp`), pesan error |
| `dangerSoft` | `#FFF1F2` | latar ikon transaksi keluar, latar pesan error |
| `warningInk` | `#B45309` | teks peringatan, "≤ 30 hari lagi", produk Deposito |
| `warningSoft` | `#FFFBEB` | latar peringatan, ikon Deposito |
| `infoInk` | `#0369A1` | teks info |
| `infoSoft` | `#F0F9FF` | latar info |
| `unguInk` | `#6D28D9` | produk Tabungan Berjangka |
| `unguSoft` | `#F5F3FF` | latar ikon Tabungan Berjangka |

> Teks di atas latar putih **selalu** memakai varian `...Ink`. `success` dan `danger` versi terang tidak cukup kontras untuk teks kecil, jadi hanya dipakai untuk bentuk (garis, batang, titik).

### 2.3 Netral

| Token | Hex | Dipakai untuk |
|---|---|---|
| `canvas` | `#F8FAFC` | latar layar (Scaffold), latar kotak saldo di dalam kartu |
| `card` | `#FFFFFF` | latar kartu, app bar, bottom nav, dialog |
| `ink` | `#0F172A` | teks utama dan judul |
| `muted` | `#64748B` | teks sekunder, label, ikon tidak aktif |
| `subtle` | `#94A3B8` | placeholder, ikon samar |
| `outline` | `#E2E8F0` | garis kartu, garis atas bottom nav |
| `outlineStrong` | `#CBD5E1` | border input |
| `hairline` | `#F1F5F9` | pemisah antar-baris, latar badge netral, track progress bar |

### 2.4 Warna produk rekening

| Produk | Ikon (latar / warna ikon) | Garis aksen atas kartu & progress bar | Ikon yang disarankan |
|---|---|---|---|
| Tabungan Reguler | `primarySoftStrong` / `primaryHover` | `primary` | dompet (`Icons.account_balance_wallet_outlined`) |
| Tabungan Berjangka | `unguSoft` / `unguInk` | `unguInk` | kalender-jam (`Icons.event_repeat_outlined`) |
| Deposito | `warningSoft` / `warningInk` | `warningInk` | gedung bank (`Icons.account_balance_outlined`) |
| Lainnya | `hairline` / `muted` | `muted` | dompet |

### 2.5 Gradien

| Nama | Nilai | Dipakai di |
|---|---|---|
| `gradienSaldo` | `primaryHover → primaryContainer`, kiri-atas → kanan-bawah | kartu Total saldo, kartu saldo di detail rekening |
| `gradienMerek` | `primary → primaryHover → primaryContainer`, kiri-atas → kanan-bawah | splash screen, header login |
| Cahaya dekoratif | lingkaran `aksen` opasitas 25–30 %, blur ±48 | pojok kanan atas kartu saldo atau panel merek |
| Latar login | `primarySoft → canvas`, atas → bawah | layar login dan aktivasi |

---

## 3. Tipografi

Font: **Plus Jakarta Sans**. Pakai paket `google_fonts`, atau bundel file `.ttf` dengan bobot 400, 500, 600, dan 700.

| Gaya | Ukuran / tinggi baris | Bobot | Letter spacing | Contoh pemakaian |
|---|---|---|---|---|
| `display` | 40 / 48 | 700 | −0,02 em (−0,8) | judul splash, hero |
| `headlineLg` | 32 / 40 | 700 | −0,02 em (−0,64) | angka besar (Total saldo di HP) |
| `headlineMd` | 24 / 32 | 600 | −0,01 em (−0,24) | judul layar ("Masuk ke akun Anda") |
| `headlineSm` | 20 / 28 | 600 | −0,01 em (−0,2) | judul seksi, judul dialog |
| `metric` | 28 / 36 | 700 | −0,02 em (−0,56) | saldo di kartu ringkasan |
| `titleMd` | 16 / 24 | 600 | −0,005 em (−0,08) | nama transaksi, nama produk |
| `bodyLg` | 16 / 24 | 400 | 0 | paragraf utama |
| `bodyMd` | 14 / 20 | 400 | 0 | teks default |
| `bodySm` | 12 / 16 | 400 | 0 | keterangan, tanggal, hint |
| `labelMd` | 13 / 16 | 600 | 0,02 em (0,26) | label input, label tab bawah |
| `labelSm` | 11 / 14 | 700 | 0,04 em (0,44), HURUF KAPITAL | *eyebrow* ("TOTAL SALDO", "SALDO") |

Aturan:
- Di Flutter, `height` = tinggi baris ÷ ukuran (mis. 20/14 = 1,43). `letterSpacing` ditulis dalam piksel (em × ukuran).
- Semua angka (nominal, nomor rekening, tanggal/jam di daftar) memakai `fontFeatures: [FontFeature.tabularFigures()]`.
- Warna teks: judul dan isi `ink`, keterangan `muted`, placeholder `subtle`.

---

## 4. Bentuk, jarak, bayangan

### 4.1 Radius

| Token | Nilai | Dipakai untuk |
|---|---|---|
| `radiusField` | 12 | input, tombol, kotak saldo di dalam kartu, item menu, ikon produk (40×40) |
| `radiusCard` | 16 | kartu |
| `radiusModal` | 24 | dialog dan bottom sheet (sudut atas) |
| `radiusPill` | 999 | badge status, indikator tab bawah, ikon transaksi (lingkaran) |

### 4.2 Jarak (kelipatan 4)

| Pemakaian | Nilai |
|---|---|
| Padding horizontal layar | 16 |
| Padding atas konten | 24 |
| Padding dalam kartu | 20 |
| Padding dalam kartu saldo | 24 |
| Jarak antar-field form | 20 |
| Jarak antar-kartu | 16 |
| Jarak antar-seksi | 32 |
| Tinggi baris transaksi | ±72 (padding vertikal 16) |
| Tinggi tombol dan input | 48 |
| Tinggi app bar | 64 |

### 4.3 Bayangan (warna dasar `#0F172A`)

| Token | Pemakaian | Nilai `BoxShadow` (offset y, blur, spread, opasitas) |
|---|---|---|
| `bayanganKartu` | kartu standar | (1, 3, 0, 4 %) + (4, 12, 0, 3 %) |
| `bayanganNaik` | kartu ditekan, kartu saldo | (4, 6, −1, 6 %) + (10, 20, −3, 5 %) |
| `bayanganPop` | menu, popover | (10, 25, −5, 8 %) + (8, 10, −6, 4 %) |
| `bayanganModal` | dialog | (25, 50, −12, 25 %) |

Kartu standar = latar `card` + border 1 px `outline` + `bayanganKartu`. Jangan memakai `elevation` Material, karena bayangannya terlalu tebal.

---

## 5. Komponen

### 5.1 Tombol
- **Utama:** `FilledButton`, latar `primary`, teks putih `titleMd` 16/600, tinggi 48, radius 12, lebar penuh di form. Ikon boleh di kanan (mis. panah masuk).
- **Sekunder:** `OutlinedButton`, border `outlineStrong`, teks `ink`.
- **Teks/tautan:** teks `primary` `labelMd`/`bodyMd` 600, tanpa garis bawah.
- **Bahaya** (Keluar): teks `dangerInk`; saat ditekan, latar `dangerSoft`.
- **Nonaktif:** opasitas 50 %.
- **Memuat:** spinner putih 20 px menggantikan ikon, tombol tidak bisa ditekan.

### 5.2 Input
- Latar `card`, border 1 px `outlineStrong`, radius 12, padding 14 × 10, teks `bodyLg` `ink`.
- Fokus: border 2 px `primary`. Error: border `dangerInk` dan teks error `bodySm` `dangerInk` di bawah field.
- Label di atas field (bukan *floating label*): `labelMd` `ink`, jarak 6 ke field.
- Hint di bawah field: `bodySm` `muted`.
- Password: ikon mata di kanan untuk menampilkan atau menyembunyikan.
- No. HP: `keyboardType: TextInputType.phone`, placeholder `08xxxxxxxxxx`.

### 5.3 Kartu Total saldo (beranda)
- Latar `gradienSaldo`, radius 16, padding 24, `bayanganNaik`, plus cahaya `aksen` 25 % di kanan atas.
- Baris atas: titik 6 px `aksen`, lalu *eyebrow* "TOTAL SALDO" (`labelSm`, `onPrimaryContainer`). Di bawahnya "3 rekening aktif" (`bodyMd`, putih 70 %).
- Tombol mata (sembunyikan saldo): lingkaran 40 px, latar putih 10 %, ikon putih.
- Nominal: `headlineLg` (HP) atau `display` (tablet), putih, angka tabular.
- Rincian per produk: kotak latar putih 8 %, radius 12. Label `labelSm` putih 60 % dan nominal `titleMd` putih.

### 5.4 Kartu rekening
- Kartu standar dengan garis aksen 4 px di sisi atas, warnanya sesuai produk (2.4).
- Kepala kartu: ikon produk 40×40 radius 12, nama produk `titleMd`, nomor rekening `bodySm` `muted` tabular dengan format `110 032 5041`, ditambah tombol salin. Badge status ada di kanan.
- Kotak saldo: latar `canvas`, radius 12, padding 16, *eyebrow* "SALDO", nominal 24/32 bobot 700 `ink`.
- Bawah kartu:
  - Produk berjangka/deposito: "Jatuh tempo 16 Mar 2027" dan "120 hari lagi". Teks `primary`, atau `warningInk` bila ≤ 30 hari. Di bawahnya progress bar tinggi 6, track `hairline`, isi warna aksen produk.
  - Produk reguler: "Bunga 1% p.a." dan tautan "Detail ›".

### 5.5 Badge status (pill)
Tinggi 24, padding horizontal 10, radius penuh, teks 11/700 dengan letter spacing 0,22. Boleh diberi titik 6 px berwarna sama dengan teks.

| Nada | Latar | Teks | Contoh |
|---|---|---|---|
| sukses | `success` 12 % | `successInk` | Aktif |
| peringatan | `warningSoft` | `warningInk` | Jatuh tempo |
| bahaya | `danger` 12 % | `dangerInk` | Diblokir |
| info | `infoInk` 10 % | `infoInk` | |
| netral | `hairline` | `muted` | Ditutup |
| utama | `primarySoftStrong` | `primaryHover` | |

### 5.6 Item transaksi
- Baris setinggi ±72, pemisah 1 px `hairline` di antara baris (tidak ada di baris terakhir).
- Ikon lingkaran 40 px:
  - masuk: latar `successSoft`, ikon `successInk`;
  - keluar: latar `dangerSoft`, ikon `dangerInk`.
- Tengah: judul `titleMd` `ink` satu baris (*ellipsis*), lalu waktu dan keterangan `bodySm` `muted`.
- Kanan: nominal `titleMd` tabular:
  - masuk: `+Rp 200.000` warna `successInk`;
  - keluar: `−Rp 50.000` warna `dangerInk`. Pakai tanda minus `−` (U+2212), bukan tanda hubung.
- Di bawah nominal (opsional): "Saldo Rp 2.563.097" `bodySm` `muted`.

Ikon kategori:

| Kategori | Label | Ikon disarankan |
|---|---|---|
| setoran_tunai | Setoran tunai | `Icons.south_west` |
| penarikan_tunai | Penarikan tunai | `Icons.north_east` |
| bunga | Bunga | `Icons.percent` |
| biaya_admin | Biaya administrasi | `Icons.receipt_long_outlined` |
| pindah_buku | Pindah buku | `Icons.swap_horiz` |
| penutupan | Penutupan rekening | `Icons.lock_outline` |
| koreksi | Koreksi | `Icons.replay` |

### 5.7 Ringkasan mutasi
Empat kartu kecil: Saldo awal, Total masuk, Total keluar, Saldo akhir. Masing-masing berisi *eyebrow* dan nominal `titleMd`/`headlineSm`. "Total masuk" berwarna `successInk` dengan ikon panah, "Total keluar" berwarna `dangerInk`. Di HP, susun dalam grid 2 × 2.

### 5.8 Navigasi
- **App bar:** latar `card` opasitas 90 % dengan blur, garis bawah `outline` 70 %, tinggi 64. Logo di kiri. Avatar 40 px di kanan: lingkaran `primary`, inisial putih `labelMd`, cincin 2 px `primarySoftStrong`.
- **Bottom navigation** (Beranda, Mutasi, Profil): latar `card`, garis atas `outline`. Item aktif berisi ikon di dalam kapsul 56×32 berlatar `primarySoftStrong`, dengan ikon dan label `primary`. Item tidak aktif berwarna `muted`. Label `labelMd`. Perhatikan *safe area* bawah.
  - Dengan `NavigationBar` Material 3: `indicatorColor: primarySoftStrong`, `backgroundColor: card`, `surfaceTintColor: transparent`.
- Badge "KONEKSI TERENKRIPSI" (opsional): pill latar `primarySoft`, ikon gembok dan teks `labelSm` `primaryHover`.

### 5.9 Dialog dan bottom sheet
Latar `card`, radius 24, `bayanganModal`, padding 24. Judul `headlineSm` `ink`. Isi `bodyMd`. Tombol utama di kanan bawah (atau lebar penuh di HP). Ikon di kiri isi: lingkaran 48 px latar `primarySoft`, ikon `primary`.

### 5.10 Pesan (banner)
Radius 12, padding 12–16, teks `bodyMd` bobot 500, kemudian detail `bodySm`.

| Jenis | Latar | Border | Teks |
|---|---|---|---|
| error | `dangerSoft` | `danger` 30 % | `dangerInk` |
| info | `infoSoft` | `primarySoftStrong` | `infoInk` |
| sukses | `successSoft` | `success` 30 % | `successInk` |
| peringatan | `warningSoft` | `warningInk` 30 % | `warningInk` |

**Kotak tips keamanan** (di login): latar `primarySoft`, garis kiri 3 px `primary`, ikon perisai `primary`, teks `bodySm` `muted`.

### 5.11 Stepper aktivasi
Dua langkah: "1. Verifikasi" dan "2. Data & password".
- Lingkaran 32 px.
- Langkah aktif: latar `primary`, angka putih.
- Langkah selesai: latar `success`, ikon centang putih.
- Langkah belum: border `outlineStrong`, angka `muted`.
- Garis penghubung 1 px `outline`.

### 5.12 Indikator kekuatan password
Batang 4 segmen. Warna sesuai skor 0–4: `danger`, `danger`, amber `#F59E0B`, `success`, `successInk`. Daftar aturan memakai ikon centang `successInk` bila terpenuhi dan `muted` bila belum.

### 5.13 Keadaan kosong, memuat, dan error
- **Memuat:** *skeleton* berbentuk sama dengan konten, warna `hairline` dengan efek *shimmer* ke `canvas`. Jangan memakai spinner layar penuh.
- **Kosong:** ikon 48 px `subtle` di dalam lingkaran `hairline`, judul `titleMd`, keterangan `bodyMd` `muted`.
- **Error:** ikon `dangerInk`, pesan, lalu tombol sekunder "Coba lagi".

---

## 6. Format data

| Data | Format | Contoh |
|---|---|---|
| Rupiah | `Rp ` + titik ribuan, tanpa desimal bila sen = 0 | `Rp 1.250.000`, `Rp 1.250,50` |
| Arah transaksi | `+` untuk masuk, `−` (U+2212) untuk keluar | `+Rp 200.000`, `−Rp 50.000` |
| Saldo disembunyikan | tetap | `Rp ••••••` |
| Nomor rekening | 3-3-sisa | `110 032 5041` |
| Rekening disamarkan | 3 digit terakhir | `•••041` |
| Tanggal | `d MMM yyyy`, locale `id_ID` | `16 Nov 2026` |
| Tanggal lengkap | `EEEE, d MMMM yyyy` | `Senin, 16 November 2026` |
| Relatif | Hari ini / Kemarin + jam | `Hari ini, 12:56` |
| No. HP | input `08…`, `62…`, `+62 …` dinormalisasi ke `08…` | `081234567890` |

Nominal dari API berupa string desimal (mis. `"2563097.00"`). Jangan dibaca sebagai `double`. Ubah ke sen (`int`) agar tidak ada galat pembulatan.

---

## 7. Logo dan ikon aplikasi

- Logo: persegi membulat (radius 11/40) berwarna `primary`, huruf **P** putih, dan titik `aksen` di kanan bawah. Sumber: `public/favicon.svg`.
- Di latar gelap (kartu saldo, splash): persegi putih, huruf **P** `primary`.
- Teks di samping logo: "Bank Provita" (`titleMd`), dengan "BANK MINI SMKN 2 SEMARANG" (`labelSm`, `primary`) di bawahnya.
- Ikon aplikasi Android (adaptive icon): latar `#0369A1`, *foreground* huruf P putih dan titik `#38BDF8`.
- Splash: latar `gradienMerek` atau `#0369A1` polos, logo versi terang di tengah.
- Status bar: ikon gelap di atas `canvas`/`card`, dan ikon terang di atas layar bergradien.

---

## 8. Mode gelap

Belum ada di versi web (web hanya mode terang). Untuk konsistensi, kunci aplikasi ke `ThemeMode.light` sampai palet gelap dirancang bersama.

---

## 9. Implementasi Flutter

Struktur yang disarankan:

```
lib/theme/
  warna.dart       // token warna + gradien
  tipografi.dart   // skala teks
  ukuran.dart      // radius, jarak, bayangan
  tema.dart        // ThemeData
  produk.dart      // gaya per produk & status
lib/utils/format.dart
```

Dependensi `pubspec.yaml`:

```yaml
dependencies:
  google_fonts: ^6.2.1
  intl: ^0.19.0
```

### 9.1 `warna.dart`

```dart
import 'package:flutter/material.dart';

/// Token warna Bank Provita. Sumber: provita-ib/src/core/theme/main.css
abstract final class Warna {
  // Merek
  static const primary = Color(0xFF0369A1);
  static const primaryHover = Color(0xFF075985);
  static const primaryActive = Color(0xFF0C4A6E);
  static const primaryContainer = Color(0xFF082F49);
  static const onPrimary = Color(0xFFFFFFFF);
  static const onPrimaryContainer = Color(0xFFBAE6FD);
  static const primarySoft = Color(0xFFF0F9FF);
  static const primarySoftStrong = Color(0xFFE0F2FE);
  static const aksen = Color(0xFF38BDF8);

  // Semantik
  static const success = Color(0xFF10B981);
  static const successInk = Color(0xFF047857);
  static const successSoft = Color(0xFFECFDF5);
  static const danger = Color(0xFFF43F5E);
  static const dangerInk = Color(0xFFBE123C);
  static const dangerSoft = Color(0xFFFFF1F2);
  static const warning = Color(0xFFF59E0B);
  static const warningInk = Color(0xFFB45309);
  static const warningSoft = Color(0xFFFFFBEB);
  static const infoInk = Color(0xFF0369A1);
  static const infoSoft = Color(0xFFF0F9FF);
  static const unguInk = Color(0xFF6D28D9);
  static const unguSoft = Color(0xFFF5F3FF);

  // Netral
  static const canvas = Color(0xFFF8FAFC);
  static const card = Color(0xFFFFFFFF);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const subtle = Color(0xFF94A3B8);
  static const outline = Color(0xFFE2E8F0);
  static const outlineStrong = Color(0xFFCBD5E1);
  static const hairline = Color(0xFFF1F5F9);

  // Gradien
  static const gradienSaldo = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryHover, primaryContainer],
  );
  static const gradienMerek = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryHover, primaryContainer],
  );
  static const gradienLatarLogin = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primarySoft, canvas],
  );
}
```

### 9.2 `tipografi.dart`

```dart
import 'dart:ui' show FontFeature;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'warna.dart';

abstract final class Teks {
  static TextStyle _g(double size, double lh, FontWeight w, {double em = 0}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        height: lh / size,
        fontWeight: w,
        letterSpacing: em * size,
        color: Warna.ink,
      );

  static final display = _g(40, 48, FontWeight.w700, em: -0.02);
  static final headlineLg = _g(32, 40, FontWeight.w700, em: -0.02);
  static final headlineMd = _g(24, 32, FontWeight.w600, em: -0.01);
  static final headlineSm = _g(20, 28, FontWeight.w600, em: -0.01);
  static final metric = _g(28, 36, FontWeight.w700, em: -0.02);
  static final titleMd = _g(16, 24, FontWeight.w600, em: -0.005);
  static final bodyLg = _g(16, 24, FontWeight.w400);
  static final bodyMd = _g(14, 20, FontWeight.w400);
  static final bodySm = _g(12, 16, FontWeight.w400);
  static final labelMd = _g(13, 16, FontWeight.w600, em: 0.02);
  /// Eyebrow: tulis teksnya dengan HURUF KAPITAL.
  static final labelSm = _g(11, 14, FontWeight.w700, em: 0.04).copyWith(color: Warna.muted);

  /// Tambahkan ke gaya apa pun untuk nominal, nomor rekening, dan jam.
  static const tabular = [FontFeature.tabularFigures()];
}

extension AngkaTabular on TextStyle {
  TextStyle get tnum => copyWith(fontFeatures: Teks.tabular);
}
```

### 9.3 `ukuran.dart`

```dart
import 'package:flutter/material.dart';

abstract final class Radius_ {
  static const field = 12.0;
  static const card = 16.0;
  static const modal = 24.0;
}

abstract final class Jarak {
  static const layar = 16.0;
  static const kartu = 20.0;
  static const kartuSaldo = 24.0;
  static const antarField = 20.0;
  static const antarKartu = 16.0;
  static const antarSeksi = 32.0;
  static const tinggiKontrol = 48.0;
}

abstract final class Bayangan {
  static const _c = Color(0xFF0F172A);
  static List<BoxShadow> get kartu => [
        BoxShadow(color: _c.withValues(alpha: .04), offset: const Offset(0, 1), blurRadius: 3),
        BoxShadow(color: _c.withValues(alpha: .03), offset: const Offset(0, 4), blurRadius: 12),
      ];
  static List<BoxShadow> get naik => [
        BoxShadow(color: _c.withValues(alpha: .06), offset: const Offset(0, 4), blurRadius: 6, spreadRadius: -1),
        BoxShadow(color: _c.withValues(alpha: .05), offset: const Offset(0, 10), blurRadius: 20, spreadRadius: -3),
      ];
  static List<BoxShadow> get pop => [
        BoxShadow(color: _c.withValues(alpha: .08), offset: const Offset(0, 10), blurRadius: 25, spreadRadius: -5),
        BoxShadow(color: _c.withValues(alpha: .04), offset: const Offset(0, 8), blurRadius: 10, spreadRadius: -6),
      ];
  static List<BoxShadow> get modal => [
        BoxShadow(color: _c.withValues(alpha: .25), offset: const Offset(0, 25), blurRadius: 50, spreadRadius: -12),
      ];
}

/// Dekorasi kartu standar: putih, border tipis, bayangan halus.
BoxDecoration dekorasiKartu() => BoxDecoration(
      color: const Color(0xFFFFFFFF),
      borderRadius: BorderRadius.circular(Radius_.card),
      border: Border.all(color: const Color(0xFFE2E8F0)),
      boxShadow: Bayangan.kartu,
    );
```

> Flutter versi lama (< 3.27) belum punya `withValues`. Pakai `withOpacity(...)` sebagai gantinya.

### 9.4 `tema.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'warna.dart';
import 'tipografi.dart';
import 'ukuran.dart';

ThemeData temaProvita() {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(Radius_.field),
    borderSide: const BorderSide(color: Warna.outlineStrong),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Warna.canvas,
    textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
      bodyColor: Warna.ink,
      displayColor: Warna.ink,
    ),
    colorScheme: const ColorScheme.light(
      primary: Warna.primary,
      onPrimary: Warna.onPrimary,
      primaryContainer: Warna.primaryContainer,
      onPrimaryContainer: Warna.onPrimaryContainer,
      secondary: Warna.aksen,
      onSecondary: Warna.primaryContainer,
      secondaryContainer: Warna.primarySoftStrong,
      onSecondaryContainer: Warna.primaryHover,
      error: Warna.dangerInk,
      onError: Colors.white,
      errorContainer: Warna.dangerSoft,
      onErrorContainer: Warna.dangerInk,
      surface: Warna.card,
      onSurface: Warna.ink,
      onSurfaceVariant: Warna.muted,
      surfaceContainerLowest: Warna.card,
      surfaceContainerLow: Warna.canvas,
      surfaceContainer: Warna.canvas,
      surfaceContainerHigh: Warna.hairline,
      outline: Warna.outlineStrong,
      outlineVariant: Warna.outline,
      surfaceTint: Colors.transparent,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Warna.card,
      foregroundColor: Warna.ink,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      toolbarHeight: 64,
      titleTextStyle: Teks.titleMd,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      shape: const Border(bottom: BorderSide(color: Warna.outline)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Warna.primary,
        foregroundColor: Warna.onPrimary,
        disabledBackgroundColor: Warna.primary.withValues(alpha: .5),
        disabledForegroundColor: Colors.white,
        minimumSize: const Size.fromHeight(Jarak.tinggiKontrol),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radius_.field)),
        textStyle: Teks.titleMd,
      ).copyWith(
        overlayColor: WidgetStatePropertyAll(Warna.primaryHover.withValues(alpha: .3)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Warna.ink,
        side: const BorderSide(color: Warna.outlineStrong),
        minimumSize: const Size(0, Jarak.tinggiKontrol),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radius_.field)),
        textStyle: Teks.titleMd,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: Warna.primary, textStyle: Teks.labelMd),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Warna.card,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      hintStyle: Teks.bodyLg.copyWith(color: Warna.subtle),
      helperStyle: Teks.bodySm.copyWith(color: Warna.muted),
      errorStyle: Teks.bodySm.copyWith(color: Warna.dangerInk),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(borderSide: const BorderSide(color: Warna.primary, width: 2)),
      errorBorder: border.copyWith(borderSide: const BorderSide(color: Warna.dangerInk)),
      focusedErrorBorder: border.copyWith(borderSide: const BorderSide(color: Warna.dangerInk, width: 2)),
    ),
    cardTheme: CardThemeData(
      color: Warna.card,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radius_.card),
        side: const BorderSide(color: Warna.outline),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Warna.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radius_.modal)),
      titleTextStyle: Teks.headlineSm,
      contentTextStyle: Teks.bodyMd,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Warna.card,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Warna.card,
      surfaceTintColor: Colors.transparent,
      indicatorColor: Warna.primarySoftStrong,
      height: 68,
      labelTextStyle: WidgetStateProperty.resolveWith((s) => Teks.labelMd.copyWith(
            color: s.contains(WidgetState.selected) ? Warna.primary : Warna.muted,
          )),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
            size: 20,
            color: s.contains(WidgetState.selected) ? Warna.primary : Warna.muted,
          )),
    ),
    dividerTheme: const DividerThemeData(color: Warna.hairline, thickness: 1, space: 1),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: Warna.primary,
      linearTrackColor: Warna.hairline,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: Warna.ink,
      contentTextStyle: Teks.bodyMd.copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radius_.field)),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? Warna.primary : Colors.transparent,
      ),
      side: const BorderSide(color: Warna.outlineStrong, width: 1.5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  );
}

// main.dart
// MaterialApp(theme: temaProvita(), themeMode: ThemeMode.light, locale: const Locale('id', 'ID'), ...)
```

### 9.5 `produk.dart` (gaya produk dan status)

```dart
import 'package:flutter/material.dart';
import 'warna.dart';

class GayaProduk {
  const GayaProduk(this.label, this.ikon, this.latarIkon, this.warnaIkon, this.aksen);
  final String label;
  final IconData ikon;
  final Color latarIkon, warnaIkon, aksen;
}

const produk = <String, GayaProduk>{
  'reguler': GayaProduk('Tabungan Reguler', Icons.account_balance_wallet_outlined,
      Warna.primarySoftStrong, Warna.primaryHover, Warna.primary),
  'berjangka': GayaProduk('Tabungan Berjangka', Icons.event_repeat_outlined,
      Warna.unguSoft, Warna.unguInk, Warna.unguInk),
  'deposito': GayaProduk('Deposito', Icons.account_balance_outlined,
      Warna.warningSoft, Warna.warningInk, Warna.warningInk),
};

GayaProduk gayaProduk(String kode) =>
    produk[kode] ??
    GayaProduk(kode, Icons.account_balance_wallet_outlined, Warna.hairline, Warna.muted, Warna.muted);

enum Nada { sukses, peringatan, bahaya, info, netral, utama }

({Color latar, Color teks}) warnaNada(Nada n) => switch (n) {
      Nada.sukses => (latar: Warna.success.withValues(alpha: .12), teks: Warna.successInk),
      Nada.peringatan => (latar: Warna.warningSoft, teks: Warna.warningInk),
      Nada.bahaya => (latar: Warna.danger.withValues(alpha: .12), teks: Warna.dangerInk),
      Nada.info => (latar: Warna.infoInk.withValues(alpha: .10), teks: Warna.infoInk),
      Nada.netral => (latar: Warna.hairline, teks: Warna.muted),
      Nada.utama => (latar: Warna.primarySoftStrong, teks: Warna.primaryHover),
    };

/// Status rekening dari API → label & nada.
const statusRekening = {
  'aktif': ('Aktif', Nada.sukses),
  'jatuh_tempo': ('Jatuh tempo', Nada.peringatan),
  'ditutup': ('Ditutup', Nada.netral),
};
```

### 9.6 `format.dart`

```dart
import 'package:intl/intl.dart';

const _minus = '−';
final _ribuan = NumberFormat.decimalPattern('id_ID');

/// "2563097.00" → 256309700 (sen). Hindari double untuk uang.
int keSen(String nilai) {
  final s = nilai.trim();
  final negatif = s.startsWith('-');
  final bagian = s.replaceFirst('-', '').split('.');
  final bulat = int.parse(bagian[0].isEmpty ? '0' : bagian[0]);
  final desimal = bagian.length > 1 ? int.parse(bagian[1].padRight(2, '0').substring(0, 2)) : 0;
  final sen = bulat * 100 + desimal;
  return negatif ? -sen : sen;
}

/// Rp 1.250.000 · +Rp 200.000 · −Rp 50.000 · Rp ••••••
String rupiah(int sen, {bool tanda = false, bool sembunyikan = false}) {
  if (sembunyikan) return 'Rp ••••••';
  final mutlak = sen.abs();
  var teks = 'Rp ${_ribuan.format(mutlak ~/ 100)}';
  if (mutlak % 100 != 0) teks += ',${(mutlak % 100).toString().padLeft(2, '0')}';
  if (sen < 0) return '$_minus$teks';
  if (tanda && sen > 0) return '+$teks';
  return teks;
}

/// 1101025041 → 110 102 5041
String formatRekening(String nomor) {
  final s = nomor.replaceAll(RegExp(r'\s'), '');
  final m = RegExp(r'^(\d{3})(\d{3})(\d+)$').firstMatch(s);
  return m == null ? s : '${m[1]} ${m[2]} ${m[3]}';
}

/// 25039 → •••039
String samarkanRekening(String nomor, [int tampil = 3]) =>
    nomor.isEmpty ? '' : '•••${nomor.substring(nomor.length - tampil.clamp(0, nomor.length))}';

/// +62 812-3456-7890 → 081234567890
String normalisasiHp(String s) {
  var x = s.replaceAll(RegExp(r'[\s\-.()]'), '');
  if (x.startsWith('+62')) x = '0${x.substring(3)}';
  else if (x.startsWith('62')) x = '0${x.substring(2)}';
  return x;
}

final tanggalPendek = DateFormat('d MMM yyyy', 'id_ID');        // 16 Nov 2026
final tanggalPanjang = DateFormat('EEEE, d MMMM yyyy', 'id_ID'); // Senin, 16 November 2026
final jam = DateFormat('HH:mm', 'id_ID');
```

Panggil `await initializeDateFormatting('id_ID');` (dari `package:intl/date_symbol_data_local.dart`) di `main()` sebelum `runApp`.

### 9.7 Contoh widget kartu Total saldo

```dart
class KartuTotalSaldo extends StatelessWidget {
  const KartuTotalSaldo({super.key, required this.totalSen, required this.jumlahRekening,
      required this.sembunyikan, required this.onToggle});
  final int totalSen;
  final int jumlahRekening;
  final bool sembunyikan;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: Warna.gradienSaldo,
        borderRadius: BorderRadius.circular(Radius_.card),
        boxShadow: Bayangan.naik,
      ),
      child: Stack(children: [
        // Cahaya biru langit
        Positioned(
          right: -80, top: -96,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 48, sigmaY: 48),
            child: Container(width: 288, height: 288,
                decoration: BoxDecoration(shape: BoxShape.circle,
                    color: Warna.aksen.withValues(alpha: .25))),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(Jarak.kartuSaldo),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 6, height: 6,
                  decoration: const BoxDecoration(color: Warna.aksen, shape: BoxShape.circle)),
              const SizedBox(width: 8),
              Text('TOTAL SALDO', style: Teks.labelSm.copyWith(color: Warna.onPrimaryContainer)),
              const Spacer(),
              IconButton.filled(
                onPressed: onToggle,
                style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: .1)),
                icon: Icon(sembunyikan ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: Colors.white, size: 20),
                tooltip: sembunyikan ? 'Tampilkan saldo' : 'Sembunyikan saldo',
              ),
            ]),
            Text('$jumlahRekening rekening aktif',
                style: Teks.bodyMd.copyWith(color: Colors.white.withValues(alpha: .7))),
            const SizedBox(height: 20),
            Text(rupiah(totalSen, sembunyikan: sembunyikan),
                style: Teks.headlineLg.tnum.copyWith(color: Colors.white)),
          ]),
        ),
      ]),
    );
  }
}
```

(`ImageFilter` diimpor dari `dart:ui`.)

---

## 10. Larangan

- ❌ Menulis hex langsung di widget.
- ❌ Memakai `success`/`danger` versi terang untuk teks.
- ❌ Memakai hijau atau merah sebagai warna dekorasi.
- ❌ Memakai biru `primary` untuk produk Tabungan Berjangka. Berjangka berwarna ungu supaya tidak tertukar dengan Reguler.
- ❌ Memakai bayangan Material (`elevation` > 0) pada kartu.
- ❌ Memakai tanda hubung `-` untuk nominal negatif. Pakai `−` (U+2212).
- ❌ Menampilkan saldo, nama, atau nomor rekening di judul notifikasi atau *app switcher* tanpa disamarkan.
- ❌ Memakai *floating label* Material. Label diletakkan di atas field, seperti di web.
