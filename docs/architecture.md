# Arsitektur Aplikasi Mobile Bank Provita

Aplikasi disusun **modular per fitur** (feature-first). Setiap fitur punya folder sendiri berisi
lapisan `data`, `domain`, dan `presentation`, sehingga fitur bisa ditambah, diubah, atau dimatikan
tanpa menyentuh fitur lain.

## Struktur folder

```
lib/
├── main_dev.dart / main_staging.dart / main_prod.dart   # entrypoint per flavor
├── app/
│   ├── app.dart          # MaterialApp.router, tema, locale id_ID
│   ├── bootstrap.dart    # init env, locale, storage, error handler, override provider
│   ├── env.dart          # baca --dart-define (DATA_SOURCE, API_BASE_URL, …)
│   ├── router.dart       # menggabungkan route semua fitur + aturan redirect
│   ├── shell.dart        # bottom nav Beranda, Mutasi, Profil (StatefulShellRoute)
│   └── dev/              # dev panel & galeri komponen (hanya ENABLE_DEV_PANEL)
├── core/
│   ├── accounts/         # rekening & mutasi (dibagi beranda, riwayat, QRIS, profil)
│   ├── config/           # envProvider, FeatureFlags
│   ├── crash/  logging/  push/   # antarmuka yang disiapkan untuk produksi
│   ├── dto/              # JSON API → entity, dipakai sumber API dan mock
│   ├── entities/         # entity bersama: Nasabah, Rekening, Transaksi, Session
│   ├── files/  forms/    # simpan/bagikan PDF; formulir data pribadi (aktivasi & profil)
│   ├── mock/             # MockServer, skenario mock, MockNasabahStore, MockPinStore
│   ├── network/          # Dio, interceptor Bearer/401/error/log aman, guardCall
│   ├── result/           # Result<T> & Failure (pesan bahasa Indonesia)
│   ├── router/           # AppRoutes: nama path untuk navigasi antarfitur
│   ├── security/         # SessionGuard (kunci/logout), LockScreen, SecureScreen, biometrik
│   ├── session/          # sessionProvider, appLockProvider, port badge notifikasi
│   ├── storage/          # SecureStore (token), Preferences
│   ├── theme/            # token design.md → ThemeData, ProductStyle
│   ├── utils/            # formatter Rupiah & tanggal, validator
│   └── widgets/          # komponen design system
└── features/
    └── <fitur>/
        ├── data/
        │   ├── sources/<fitur>_source.dart         # kontrak sumber data
        │   ├── sources/<fitur>_mock_source.dart    # baca assets/mock/<fitur>/*.json
        │   ├── sources/<fitur>_remote_source.dart  # panggil API Laravel
        │   └── <fitur>_repository_impl.dart
        ├── domain/
        │   ├── entities/
        │   └── <fitur>_repository.dart             # kontrak (abstract)
        ├── presentation/{pages,widgets,providers}
        └── <fitur>_routes.dart                     # daftar GoRoute milik fitur
```

Fitur yang ada: `onboarding`, `auth`, `home`, `transactions`, `notifications`, `profile`, `qris`,
`qr_receive`, `security`, `loans`.

## Aturan

1. **Fitur tidak boleh meng-import fitur lain.** Yang dibagi diletakkan di `core/`. Navigasi
   antarfitur memakai konstanta `AppRoutes` (mis. `context.push(AppRoutes.scan)`).
   Hanya `lib/app/` yang boleh meng-import banyak fitur (untuk menggabungkan route/override).
   Dicek otomatis: `dart run tool/check_feature_imports.dart`.
2. **Layar hanya bergantung pada provider & entity**, tidak pernah langsung pada Dio atau file mock.
3. **Tidak ada warna/ukuran font mentah di `features/`.** Pakai `AppColors`, `AppTypography`,
   `AppSpacing`, `AppRadius`, `AppShadows` (juga dicek oleh skrip di atas).
4. **Uang dari API selalu `int` sen** (`saldoSen`, `nominalSen`), tidak pernah `double`. Simulasi QRIS dan
   pinjaman memakai rupiah utuh.
5. Data yang dibagi beberapa fitur (rekening, mutasi, sesi) ada di `core/`, bukan di salah satu fitur.
   Contoh: badge notifikasi di beranda membaca port `unreadNotificationCountProvider` (core),
   yang di-override di `app/bootstrap.dart` dengan provider dari fitur notifikasi.

## Alur data

```
Layar (ConsumerWidget)
  └─ ref.watch(xxxProvider)                    presentation/providers (Riverpod)
       └─ XxxRepository (abstract, domain)
            └─ XxxRepositoryImpl (data) ── guardCall → Result<T> / Failure
                 └─ XxxSource
                      ├─ XxxMockSource  → MockServer → assets/mock/<fitur>/*.json
                      └─ XxxRemoteSource → Dio → API_BASE_URL (/api/v1)
```

Pemilihan sumber data dilakukan di provider repository:

```dart
@riverpod
HomeRepository homeRepository(Ref ref) => HomeRepositoryImpl(
  ref.watch(envProvider).useMock
      ? HomeMockSource(ref.watch(mockServerProvider))
      : HomeRemoteSource(ref.watch(dioProvider)),
);
```

Karena layar hanya mengenal provider, mengganti `DATA_SOURCE=mock` → `api` **tidak** mengubah
kode layar.

## Mock server

`core/mock/mock_server.dart`:

- memuat JSON dari `assets/mock/`, delay acak 300–800 ms;
- menyimpan perubahan in-memory (akun, token, password, profil, dan data fitur simulasi);
- `MockNasabahStore` meniru aturan dan bentuk JSON `provita-web`, sehingga melewati DTO dan pemetaan
  error yang sama dengan mode API;
- skenario dari dev panel: `normal`, `saldoKurang`, `koneksiError`, `qrInvalid`, `kosong`.

Data contoh mengikuti model backend: satu nasabah punya banyak rekening (Tabungan Reguler,
Tabungan Berjangka, Deposito). Tanggal transaksi disimpan relatif (`hari_lalu`, `jam`) sehingga
"Hari ini" selalu berisi data.

## Routing

`go_router` dengan `StatefulShellRoute.indexedStack` untuk tab Beranda, Mutasi, dan Profil. Tab Notifikasi
dan tombol QRIS tengah hanya ada bila flag-nya menyala. Aturan redirect ada di `resolveRedirect()`
(`app/router.dart`) dan diuji di `test/app/redirect_test.dart`:

- terkunci → `/terkunci?from=<tujuan>`, apa pun tujuannya;
- belum onboarding → `/onboarding`;
- belum login → `/login?from=<tujuan>`;
- sudah login di halaman publik → tujuan `from` atau `/beranda`.

Deep link: skema `bankprovita://` (Android intent-filter, iOS `CFBundleURLTypes`), mis.
`bankprovita://app/riwayat`.

## Keamanan

- Token di `flutter_secure_storage`; password tidak pernah disimpan. 401 dari API mengakhiri sesi, kecuali
  dari login, aktivasi, dan permintaan sesi lama.
- **Kunci dan logout berbeda** (`SessionController`):

  | Kejadian | Biometrik aktif | Biometrik mati |
  | --- | --- | --- |
  | Diam 5 menit, atau kembali dari background > 5 menit | terkunci, token tetap | token dicabut dan dihapus → login |
  | Aplikasi dibuka ulang | terkunci, token tetap | token dicabut dan dihapus → login |
  | Keluar manual | token dicabut dan dihapus | token dicabut dan dihapus |

  Membuka kunci = biometrik berhasil, lalu token diperiksa lewat `GET /nasabah/me`; token yang ditolak
  berakhir di login. Selama terkunci sesi di memori kosong, jadi tidak ada permintaan yang membawa token.
  `LockScreen` dipasang di atas Navigator sehingga menutup dialog, bottom sheet, dan deep link.
- `SecureScreen`: `FLAG_SECURE` di Android untuk layar berisi password, saldo, atau data pribadi; di iOS
  `AppDelegate` menutup konten dengan overlay saat aplikasi tidak aktif (app switcher).
- Batas percobaan login dan aktivasi ditentukan server; aplikasi menampilkan `sisa_percobaan` dan menghitung
  mundur `retry_after`.
- `SafeLogInterceptor`: hanya di build debug non-prod. Header tidak dicatat dan semua nilai disamarkan
  kecuali daftar field yang aman.
- Cadangan Android dimatikan, dan item Keychain iOS tidak berpindah perangkat.

## Feature flag

`core/config/feature_flags.dart`. Nilai bawaan adalah rilis pertama yang hanya baca: QRIS, QR Saya, transfer,
pinjam alat, pinjaman, notifikasi, pengumuman, PIN, limit, dan perangkat **mati**. Fitur yang mati tidak punya
route (deep link berakhir di "Halaman Tidak Ditemukan"), tab, menu, maupun teks onboarding.

`ENABLE_SIMULASI=true` menyalakan semuanya untuk demo, hanya bila `DATA_SOURCE=mock` dan bukan prod.

## State management

Riverpod 3 dengan `riverpod_generator` untuk provider fitur. Retry otomatis Riverpod dimatikan
di `ProviderScope` agar `ErrorState` langsung tampil. Infrastruktur core yang perlu di-override
(env, preferences, port badge) memakai `Provider` biasa.
