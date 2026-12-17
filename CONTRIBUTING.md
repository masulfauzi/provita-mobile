# Panduan Kontribusi

Panduan ini untuk tim pengembang dan siswa Teaching Factory (TeFa) yang ikut mengembangkan aplikasi.

## Branch

- `main` — selalu bisa di-build; hanya lewat pull request yang lolos CI.
- Branch kerja: `feat/<nama>`, `fix/<nama>`, `docs/<nama>`, `chore/<nama>`.
  Contoh: `feat/tabungan-berjangka`, `fix/format-tanggal-riwayat`.

## Pesan commit

Format [Conventional Commits](https://www.conventionalcommits.org/id/), bahasa Indonesia:

```
feat(qris): tambah pilihan sumber dana
fix(riwayat): perbaiki filter bulan saat pergantian tahun
docs: perbarui kontrak API notifikasi
```

Jenis: `feat`, `fix`, `refactor`, `test`, `docs`, `chore`, `ci`. Rujuk issue bila ada (`Closes #12`).

## Sebelum membuat pull request

```bash
dart format lib test integration_test tool
dart analyze --fatal-infos
dart run tool/check_feature_imports.dart
flutter test
```

Bila mengubah komponen di `core/widgets/`, perbarui golden: `flutter test --update-goldens --tags golden`
dan periksa gambarnya di `test/goldens/goldens/`.

## Membuat fitur baru

1. Jalankan generator:
   ```bash
   tool/new_feature.sh nama_fitur
   ```
   Hasilnya:
   ```
   lib/features/nama_fitur/
   ├── data/sources/{nama_fitur_source, _mock_source, _remote_source}.dart
   ├── data/nama_fitur_repository_impl.dart
   ├── domain/nama_fitur_repository.dart
   ├── presentation/{pages,widgets,providers}/
   └── nama_fitur_routes.dart
   assets/mock/nama_fitur/data.json
   ```
2. Tambahkan `- assets/mock/nama_fitur/` di bagian `flutter: assets:` pada `pubspec.yaml`.
3. Tambahkan path di `lib/core/router/app_routes.dart`, lalu gabungkan `namaFiturRoutes` di
   `lib/app/router.dart`.
4. Isi data contoh di `assets/mock/nama_fitur/` dan entity di `domain/entities/`
   (pakai `freezed` + `json_serializable` bila perlu JSON).
5. `dart run build_runner build -d`.
6. Tulis test minimal untuk logika di `domain/` dan satu widget test untuk layar utama.

## Aturan yang wajib diikuti

- **Jangan meng-import fitur lain.** Butuh data fitur lain? Pindahkan ke `core/` atau buat port di
  `core/` yang di-override di `app/`. Navigasi lewat `AppRoutes`.
- **Layar tidak boleh memanggil Dio atau membaca file mock langsung** — selalu lewat provider → repository.
- **Tanpa warna/ukuran font mentah** di `features/`: pakai `AppColors`, `AppTypography`, `AppSpacing`,
  `AppRadius`, `AppShadows`, dan komponen di `core/widgets/`.
- **Uang dari API = `int` sen** (`saldoSen`, `nominalSen`), tidak pernah `double`; tampilkan dengan `rupiahSen()`. Tanggal dengan helper di `core/utils/formatters.dart`.
- **Fitur tanpa dukungan backend** diberi saklar di `core/config/feature_flags.dart` dan bawaannya mati, termasuk
  route-nya.
- Teks antarmuka memakai Bahasa Indonesia yang ramah dan jelas.
- Data pribadi asli siswa/guru **tidak boleh** masuk ke `assets/mock/` atau repo.

## Menjalankan dengan data mock

Lihat bagian "Akun mock" dan "Dev panel" di `README.md`. Gunakan skenario mock (Saldo Kurang,
Koneksi Error, QR Invalid, Kosong) untuk memeriksa tampilan kondisi gagal dan kosong.
