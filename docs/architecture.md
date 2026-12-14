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
│   ├── shell.dart        # bottom nav 5 slot (StatefulShellRoute)
│   └── dev/              # dev panel & galeri komponen (hanya ENABLE_DEV_PANEL)
├── core/
│   ├── accounts/         # rekening & mutasi (dibagi beranda, riwayat, QRIS, profil)
│   ├── config/           # envProvider, FeatureFlags
│   ├── crash/  logging/  push/   # antarmuka yang disiapkan untuk produksi
│   ├── entities/         # entity bersama: Nasabah, Rekening, Transaksi, Session
│   ├── mock/             # MockServer, skenario mock, MockPinStore
│   ├── network/          # Dio, interceptor Bearer/401/error, guardCall
│   ├── result/           # Result<T> & Failure (pesan bahasa Indonesia)
│   ├── router/           # AppRoutes: nama path untuk navigasi antarfitur
│   ├── security/         # SessionGuard (auto-logout), SecureScreen, biometrik
│   ├── session/          # sessionProvider, port badge notifikasi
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
4. **Uang selalu `int` rupiah**, tidak pernah `double`. Format dengan `rupiah()`.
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
- menyimpan perubahan in-memory (saldo setelah bayar QRIS, notifikasi dibaca, PIN baru, perangkat);
- skenario dari dev panel: `normal`, `saldoKurang`, `koneksiError`, `qrInvalid`, `kosong`.

Data contoh mengikuti model backend: satu nasabah punya banyak rekening (Tabungan Reguler,
Tabungan Berjangka, Deposito). Tanggal transaksi disimpan relatif (`hari_lalu`, `jam`) sehingga
"Hari ini" selalu berisi data.

## Routing

`go_router` dengan `StatefulShellRoute.indexedStack` untuk 4 tab (Beranda, Riwayat, Notifikasi,
Profil) + tombol QRIS tengah yang membuka pemindai layar penuh. Aturan redirect ada di
`resolveRedirect()` (`app/router.dart`) dan diuji di `test/app/redirect_test.dart`:

- belum onboarding → `/onboarding`;
- belum login → `/login?from=<tujuan>`;
- sudah login di halaman publik → tujuan `from` atau `/beranda`.

Deep link: skema `bankprovita://` (Android intent-filter, iOS `CFBundleURLTypes`), mis.
`bankprovita://app/riwayat`.

## Keamanan

- Token Sanctum di `flutter_secure_storage`; 401 dari API → logout otomatis.
- `SessionGuard`: auto-logout setelah 5 menit tanpa sentuhan, dan saat kembali dari background
  lebih dari 5 menit.
- `SecureScreen`: `FLAG_SECURE` di Android (layar PIN, login, bayar QRIS, ubah PIN); di iOS
  `AppDelegate` menutup konten dengan overlay saat aplikasi tidak aktif (app switcher).
- PIN salah 3× di login → kunci 30 detik.

## State management

Riverpod 3 dengan `riverpod_generator` untuk provider fitur. Retry otomatis Riverpod dimatikan
di `ProviderScope` agar `ErrorState` langsung tampil. Infrastruktur core yang perlu di-override
(env, preferences, port badge) memakai `Provider` biasa.
