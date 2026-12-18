# Bank Provita Mobile

Aplikasi mobile nasabah **Bank Provita** — Bank Mini SMK Negeri 2 Semarang — untuk Android dan iOS,
dibangun dengan Flutter. Tampilan mengikuti design system versi web yang didokumentasikan di
[`design.md`](design.md); alur layar berasal dari template Stitch (`design/stitch/`).

Rilis pertama **hanya baca**: aktivasi akun, login dengan No. HP + password, saldo, mutasi, rekening koran
PDF, dan pengelolaan akun lewat API nasabah `provita-web` (`/api/v1/nasabah/*`). Aplikasi juga berjalan
penuh tanpa server dengan **data tiruan (mock)** yang mengikuti kontrak yang sama.

> QRIS, QR Saya, transfer, pinjam alat, pinjaman, notifikasi, PIN, dan limit **hanya simulasi** dan mati di
> rilis ini. QRIS sungguhan membutuhkan kerja sama dengan penyelenggara berizin Bank Indonesia.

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
| `KEBIJAKAN_PRIVASI_URL` | `https://…` | Tautan kebijakan privasi di Profil dan aktivasi; tersembunyi bila kosong, wajib untuk rilis toko |
| `ENABLE_SIMULASI` | `false` | Menyalakan fitur simulasi (QRIS, notifikasi, …); hanya berlaku dengan `mock` dan di luar prod |

## Akun mock

| Jenis | No. HP | Password |
| --- | --- | --- |
| Siswa: Ahmad Faiz Pratama (X RPL 1) | `081234567801` | `Provita2026` |
| Guru: Budi Santoso, S.Kom. | `081234567802` | `Provita2026` |
| Karyawan: Sri Wahyuni | `081234567803` | `Provita2026` |

Untuk mencoba **aktivasi**: NISN `0090025039` dengan nomor rekening `25102` (Ayu Lestari). Nasabah lembaga
tidak bisa memakai aplikasi: No. nasabah `NSB-000045` dengan rekening `0000450001` (OSIS SMKN 2 Semarang) ditolak `422`. Lima kali gagal
login atau verifikasi menahan percobaan berikutnya selama satu menit, seperti server. PIN simulasi: `123456`.

**Kode aktivasi** boleh dikosongkan selama saklar **Kode aktivasi wajib** di dev panel mati (bawaan, sama dengan
server). Bila dinyalakan, kode Ayu Lestari adalah `AYU2-5K7M`; akun yang dihapus lewat aplikasi memakai
`BARU-2345` sebagai kode baru "dari teller".

### Dev panel (flavor dev/staging)

Tombol melayang **DEV** (bisa digeser) berisi:
- **Skenario mock**: Normal, Saldo Kurang, Koneksi Error, QR Invalid, Kosong;
- **Kode aktivasi wajib**: meniru saklar server `IB_KODE_AKTIVASI_WAJIB`;
- **Reset data mock** (akun, password, dan data simulasi kembali ke awal);
- **Ganti peran** Siswa/Guru;
- **Galeri komponen** (`/dev/gallery`) — pengganti Storybook.

Dengan `ENABLE_SIMULASI=true`, kegagalan bayar QRIS bisa diperagakan: pindai QR contoh dulu, lalu (di layar Bayar QRIS) pilih
skenario **Saldo Kurang** atau **Koneksi Error** dari dev panel sebelum memasukkan PIN; **PIN salah**
cukup dengan memasukkan PIN selain `123456`.

Di emulator/simulator tanpa kamera, layar Scan QRIS punya tombol **"Gunakan QR contoh (simulasi)"**.
Kode bayar manual: `ID102030405060` (Kantin Bu Sri).

## Memakai API

Ubah `DATA_SOURCE` menjadi `api` dan isi `API_BASE_URL` di `env/<flavor>.json`, lalu jalankan ulang. Kode layar
tidak berubah: provider repository memilih `*RemoteSource` alih-alih `*MockSource`.

- Produksi: `https://provita.skanida.my.id/api/v1`. Belum ada server staging, jadi flavor staging tetap `mock`;
  jangan mengarahkannya ke produksi.
- Lokal: jalankan `provita-web` dengan `APP_ENV=local` dan seeder (lihat `docs/api-nasabah.md` di repo itu).
  Dari emulator Android alamatnya `http://10.0.2.2:8000/api/v1`. Alamat selain
  lokal wajib HTTPS.
- Kontrak API: [`docs/api-contract.md`](docs/api-contract.md).

Uji repository sungguhan terhadap backend lokal. Data berubah selama test, jadi pakai database sekali pakai yang
baru di-seed; alamat selain localhost ditolak:

```bash
flutter test test/e2e --dart-define=E2E_API=http://127.0.0.1:8000/api/v1
```

Bila backend memakai `IB_KODE_AKTIVASI_WAJIB=true`, tambahkan `--dart-define=E2E_TELLER_PASSWORD=…` (nilai
`SEED_TELLER_PASSWORD`, dengan `PERANGKAT_WAJIB=false`); kode diterbitkan test lewat panel teller. Test memakan sekitar
tiga menit karena menunggu batas permintaan per menit.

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
dart analyze --fatal-infos                    # very_good_analysis + riverpod_lint
dart run tool/check_feature_imports.dart      # aturan arsitektur
flutter test                                  # unit, widget, golden (alchemist)
flutter test --update-goldens --tags golden   # perbarui golden setelah mengubah komponen
flutter test integration_test --flavor dev -d <id simulator/emulator>
```

Pakai `dart analyze`, bukan `flutter analyze`: yang terakhir bisa selesai sebelum plugin `riverpod_lint` melapor,
sehingga temuannya kadang tidak muncul.

Golden "macos" hanya diuji di mesin lokal; CI memakai golden "ci" (teks diganti blok) agar stabil
lintas OS.

CI (GitHub Actions, `.github/workflows/ci.yml`): analyze, cek import, test + coverage, build APK debug
(diunggah sebagai artefak), dan build iOS tanpa signing di macOS. Build number diambil dari nomor run CI;
versi mengikuti SemVer di `pubspec.yaml`.

Rilis toko: alur **Rilis** (`.github/workflows/rilis.yml`) membangun AAB dan IPA prod bertanda tangan, hanya dijalankan
manual dan tidak mengunggah ke toko. Persyaratan, secret, teks toko, dan jawaban privasi: [`docs/rilis.md`](docs/rilis.md).

## Platform

- **Android**: flavor di `android/app/build.gradle.kts` (Kotlin DSL); izin `INTERNET` dan
  `USE_BIOMETRIC`; `MainActivity` = `FlutterFragmentActivity` + channel `FLAG_SECURE`.
  Keystore release dibaca dari `android/key.properties` (tidak di-commit). Tanpa file itu release dev dan staging
  memakai debug signing, sedangkan release prod **digagalkan**.
- **iOS**: build configuration & scheme per flavor dibuat oleh `ruby tool/ios_flavors.rb` (aman dijalankan
  ulang). `Info.plist` berisi locale `id`, skema URL `bankprovita`, dan teks izin Face ID;
  data yang dikumpulkan ditulis di `PrivacyInfo.xcprivacy`.
  Signing: isi tim Apple Developer sekolah di Xcode (Runner › Signing & Capabilities) saat siap distribusi;
  untuk template cukup simulator / `--no-codesign`.
- Ikon & splash: `dart run flutter_launcher_icons` (file `flutter_launcher_icons-<flavor>.yaml`) dan
  `dart run flutter_native_splash:create`, warna primary `#0369A1` (lihat `design.md`).
- Font Plus Jakarta Sans dibundel di `assets/fonts/` (lisensi OFL) agar tampil tanpa internet.

## Disiapkan untuk produksi (belum dipasang)

- Firebase Cloud Messaging (`core/push/push_service.dart`) dan Crashlytics/Sentry
  (`core/crash/crash_reporter.dart`) per flavor.
- Keystore, sertifikat iOS, akun developer, dan halaman kebijakan privasi; lihat [`docs/rilis.md`](docs/rilis.md).
- Certificate pinning & deteksi root/jailbreak.
