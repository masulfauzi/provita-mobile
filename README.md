# Bank Provita Mobile

Aplikasi mobile nasabah **Bank Provita** — Bank Mini SMK Negeri 2 Semarang — untuk Android dan iOS,
dibangun dengan Flutter. Tampilan mengikuti design system versi web yang didokumentasikan di
[`design.md`](design.md); alur layar berasal dari template Stitch (`design/stitch/`).

Saat ini aplikasi berjalan penuh dengan **data tiruan (mock)**. Semua layar bisa dinavigasi dan semua
alur bisa dicoba. Integrasi ke API nasabah `provita-web` (`/api/v1/nasabah/*`) sedang dikerjakan;
`DATA_SOURCE=api` belum bisa dipakai karena remote source masih memakai kontrak lama.

> Fitur QRIS kantin, transfer antarsiswa, autodebet SPP, dan limit harian **hanya simulasi**.
> QRIS sungguhan membutuhkan kerja sama dengan penyelenggara jasa pembayaran berizin Bank Indonesia.

## Kebutuhan

| Alat | Versi |
| --- | --- |
| Flutter | **3.47.7** (stable) — tercatat di `.fvmrc`; disarankan [FVM](https://fvm.app) |
| Dart | 3.13 (ikut Flutter) |
| Android Studio + Android SDK | compileSdk 37, minSdk 23, JDK 17 |
| Xcode | 26+ (iOS minimum 15.0, batas minimum Flutter 3.47) |
| Ruby + gem `xcodeproj` | untuk skrip `tool/ios_flavors.rb` (plugin iOS di-resolve lewat Swift Package Manager) |

Dengan FVM: `fvm install && fvm flutter …` (atau `fvm use` lalu jalankan `flutter` seperti biasa).

## Setup

```bash
flutter pub get
for f in env/*.example.json; do cp "$f" "${f%.example.json}.json"; done   # env lokal (tidak di-commit)
dart run build_runner build -d      # file *.g.dart / *.freezed.dart sudah di-commit; jalankan bila model berubah
```

## Menjalankan per flavor

| Flavor | Entry point | ID aplikasi | Nama |
| --- | --- | --- | --- |
| dev | `lib/main_dev.dart` | `id.sch.smkn2semarang.bankprovita.dev` | Provita DEV |
| staging | `lib/main_staging.dart` | `id.sch.smkn2semarang.bankprovita.stg` | Provita STG |
| prod | `lib/main_prod.dart` | `id.sch.smkn2semarang.bankprovita` | Bank Provita |

```bash
flutter run --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json
flutter run --flavor staging -t lib/main_staging.dart --dart-define-from-file=env/staging.json

# Build
flutter build apk --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json
flutter build ios --flavor dev -t lib/main_dev.dart --dart-define-from-file=env/dev.json --no-codesign
```

VS Code: konfigurasi per flavor sudah tersedia di `.vscode/launch.json` (menu Run and Debug).

### Variabel env (`env/<flavor>.json`)

| Kunci | Contoh | Fungsi |
| --- | --- | --- |
| `APP_NAME` | `Provita DEV` | Judul aplikasi |
| `API_BASE_URL` | `http://10.0.2.2:8000/api/v1` | Base URL API Laravel (`10.0.2.2` = localhost dari emulator Android) |
| `DATA_SOURCE` | `mock` / `api` | Sumber data |
| `ENABLE_DEV_PANEL` | `true` / `false` | Tombol melayang "DEV" + galeri komponen |

## Akun mock

| Peran | NIS / NIP / No. rekening | PIN |
| --- | --- | --- |
| Siswa — Ahmad Faiz Pratama (X RPL 1) | `0075849201` | `123456` |
| Guru — Budi Santoso, S.Kom. | `198703152010011004` atau `0012030001` | `123456` |

PIN salah 3× mengunci login 30 detik. Ganti peran cepat lewat dev panel.

### Dev panel (flavor dev/staging)

Tombol melayang **DEV** (bisa digeser) berisi:
- **Skenario mock**: Normal, Saldo Kurang, Koneksi Error, QR Invalid, Kosong;
- **Reset data mock** (saldo, notifikasi, PIN, perangkat kembali ke awal);
- **Ganti peran** Siswa/Guru;
- **Galeri komponen** (`/dev/gallery`) — pengganti Storybook.

Untuk memperagakan kegagalan bayar QRIS: pindai QR contoh dulu, lalu (di layar Bayar QRIS) pilih
skenario **Saldo Kurang** atau **Koneksi Error** dari dev panel sebelum memasukkan PIN; **PIN salah**
cukup dengan memasukkan PIN selain `123456`.

Di emulator/simulator tanpa kamera, layar Scan QRIS punya tombol **"Gunakan QR contoh (simulasi)"**.
Kode bayar manual: `ID102030405060` (Kantin Bu Sri).

## Pindah dari mock ke API

> Belum bisa dipakai sampai remote source disesuaikan dengan `docs/api-contract.md`. API produksi:
> `https://provita.skanida.my.id/api/v1`. Belum ada server staging, jadi flavor staging tetap `mock`;
> jangan mengarahkannya ke produksi.

1. Ubah `DATA_SOURCE` menjadi `api` dan isi `API_BASE_URL` di `env/<flavor>.json`.
2. Jalankan ulang aplikasi. Tidak ada kode layar yang berubah: provider repository memilih
   `*RemoteSource` alih-alih `*MockSource`.
3. Kontrak API beserta status tiap endpoint ada di [`docs/api-contract.md`](docs/api-contract.md).
   Saat backend belum menyediakan endpoint, layar menampilkan `ErrorState` dengan tombol "Coba Lagi".

## Struktur modul

Ringkasnya (detail di [`docs/architecture.md`](docs/architecture.md)):

```
lib/app/        bootstrap, router, shell, dev panel
lib/core/       tema, komponen, network, storage, mock, keamanan, rekening bersama
lib/features/   onboarding · auth · home · transactions · notifications · profile
                qris · qr_receive · security · loans
assets/mock/    data contoh per fitur
design.md       design system (warna, tipografi, komponen) — acuan lib/core/theme
design/stitch/  template Stitch (HTML, screenshot) — acuan alur layar
```

Aturan utama: fitur tidak boleh meng-import fitur lain; yang dibagi diletakkan di `core/`, navigasi
lewat `AppRoutes`. Dicek dengan `dart run tool/check_feature_imports.dart`.

## Menambah fitur baru

```bash
tool/new_feature.sh tabungan_berjangka
```

Skrip membuat kerangka `data/`, `domain/`, `presentation/`, routes, dan `assets/mock/<fitur>/data.json`.
Lalu: daftarkan folder mock di `pubspec.yaml`, tambahkan path di `core/router/app_routes.dart`,
gabungkan routes di `app/router.dart`, jalankan `dart run build_runner build -d`.
Panduan lengkap di [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Kualitas

```bash
flutter analyze                               # very_good_analysis + riverpod_lint
dart run tool/check_feature_imports.dart      # aturan arsitektur
flutter test                                  # unit, widget, golden (alchemist)
flutter test --update-goldens --tags golden   # perbarui golden setelah mengubah komponen
flutter test integration_test --flavor dev -d <id simulator/emulator>
```

Golden "macos" hanya diuji di mesin lokal; CI memakai golden "ci" (teks diganti blok) agar stabil
lintas OS.

CI (GitHub Actions, `.github/workflows/ci.yml`): analyze, cek import, test + coverage, build APK debug
(diunggah sebagai artefak), dan build iOS tanpa signing di macOS. Build number diambil dari nomor run CI;
versi mengikuti SemVer di `pubspec.yaml`.

## Platform

- **Android**: flavor di `android/app/build.gradle.kts` (Kotlin DSL); izin `CAMERA`, `USE_BIOMETRIC`,
  `INTERNET`, `POST_NOTIFICATIONS`; `MainActivity` = `FlutterFragmentActivity` + channel `FLAG_SECURE`.
  Keystore release dibaca dari `android/key.properties` (tidak di-commit); tanpa file itu build release
  memakai debug signing.
- **iOS**: build configuration & scheme per flavor dibuat oleh `ruby tool/ios_flavors.rb` (aman dijalankan
  ulang). `Info.plist` berisi izin kamera, Face ID, galeri; locale `id`; skema URL `bankprovita`.
  Signing: isi tim Apple Developer sekolah di Xcode (Runner › Signing & Capabilities) saat siap distribusi;
  untuk template cukup simulator / `--no-codesign`.
- Ikon & splash: `dart run flutter_launcher_icons` (file `flutter_launcher_icons-<flavor>.yaml`) dan
  `dart run flutter_native_splash:create`, warna primary `#0369A1` (lihat `design.md`).
- Font Plus Jakarta Sans dibundel di `assets/fonts/` (lisensi OFL) agar tampil tanpa internet.

## Disiapkan untuk produksi (belum dipasang)

- Firebase Cloud Messaging (`core/push/push_service.dart`) dan Crashlytics/Sentry
  (`core/crash/crash_reporter.dart`) per flavor.
- Signing Android release & sertifikat iOS; distribusi Play Console Internal Testing dan TestFlight.
- Certificate pinning & deteksi root/jailbreak.
