# Rilis ke Google Play dan App Store

Panduan untuk pemilik aplikasi. Tanda **[KEPUTUSAN PEMILIK]** berarti isinya belum ada dan tidak boleh dikarang.
Tidak ada yang diunggah otomatis: alur `Rilis` hanya menghasilkan berkas, pengunggahan dilakukan pemilik.

Persyaratan toko di bawah diperiksa di situs resmi pada **17 Desember 2026**. Periksa lagi sebelum mengirim.

## 1. Yang menghalangi rilis

| # | Yang dibutuhkan | Untuk | Sumber |
| --- | --- | --- | --- |
| 1 | **Akun developer organisasi** atas nama lembaga yang menyediakan layanan, bukan perorangan. Google mewajibkannya untuk layanan keuangan dan aplikasi pemerintah, dan meminta nomor D-U-N-S; lembaga pemerintah tanpa D-U-N-S menghubungi dukungan Google saat mendaftar | Keduanya | [G1], [A1] 5.1.1(ix) |
| 2 | **Halaman kebijakan privasi** publik (HTTPS, bukan PDF, tanpa login), lalu isi `KEBIJAKAN_PRIVASI_URL`. Kedua toko mewajibkan tautannya di toko **dan** di dalam aplikasi | Keduanya | [G2], [A1] 5.1.1(i) |
| 3 | **Halaman web permintaan hapus akun**, bisa dipakai tanpa memasang aplikasi lagi, menyebut nama aplikasi atau developer | Google | [G3] |
| 4 | **Akun demo** yang selalu aktif di server produksi, tanpa kode sekali pakai | Keduanya | [G4], [A1] 2.1 |
| 5 | **Kontak dukungan** resmi: email, dan halaman dukungan yang memuat kontak | Keduanya | [G5], [A2] |
| 6 | **Dasar hukum** menyebut diri "bank" dan menghimpun tabungan siswa, serta bukti bila diminta. Apple mensyaratkan izin yang diperlukan bagi aplikasi pengelolaan uang | Keduanya | [A1] 3.2.1(viii) |
| 7 | **Persetujuan orang tua/wali** untuk data anak, lihat bagian 6 | Keduanya | [G6], [A1] 5.1.4, [H1] |
| 8 | Keystore upload Android; sertifikat dan provisioning profile Apple | Keduanya | bagian 3 dan 4 |

Akun Google Play perorangan yang dibuat setelah 13 November 2023 juga wajib uji tertutup dengan minimal 12 penguji selama
14 hari berturut-turut [G7]. Syarat itu tidak disebut untuk akun organisasi.

## 2. Persyaratan teknis

| Syarat | Keadaan di repo | Sumber |
| --- | --- | --- |
| Google: aplikasi baru dan pembaruan menarget API 36 sejak 31 Agustus 2026 | `targetSdk = 36` | [G8] |
| Apple: dibangun dengan Xcode 26 / SDK iOS 26 sejak 28 April 2026 | Alur rilis memakai `macos-26` dan menolak Xcode di bawah 26 | [A3] |
| Apple: menarget iOS 13 atau lebih baru sejak 9 September 2026 | iOS 15.0 | [A3] |
| Apple: manifest privasi dan alasan API tertentu | `ios/Runner/PrivacyInfo.xcprivacy`; plugin membawa manifest sendiri (`UserDefaults` alasan `1C8F.1` dari `shared_preferences`) | [A3], [A4] |
| Hapus akun dari dalam aplikasi | Profil → Hapus Akun Login | [G3], [A5] |
| Apple: enkripsi | `ITSAppUsesNonExemptEncryption = false`: hanya HTTPS dan penyimpanan aman standar | [A6], [A7] |

Catatan enkripsi: HTTPS di Flutter memakai pustaka kriptografi yang ikut di dalam aplikasi, bukan milik iOS. Untuk itu Apple
meminta deklarasi enkripsi Prancis **bila aplikasi dibagikan di Prancis** [A7]. Saran: pilih **Indonesia saja** sebagai
negara distribusi. Tanggung jawab jawaban ekspor tetap pada pemilik akun [A6].

Plugin kamera dan galeri (`mobile_scanner`, `image_picker`, `permission_handler`, `gal`) dilepas. Fitur QRIS mati di rilis ini, tetapi di iOS plugin yang
terpasang tetap membawa kode kamera dan galeri sehingga App Store menuntut teks izinnya. Simulasi QRIS di dev tetap bisa
dipakai dengan QR contoh dan kode manual. Bila QRIS sungguhan dibuat, pasang lagi pluginnya di proyek itu.

## 3. Build Android

### Menyiapkan sekali

1. Buat keystore di komputer pemilik, **di luar repo**:

   ```bash
   keytool -genkeypair -v -keystore provita-upload.jks -alias upload -keyalg RSA -keysize 4096 -validity 10000
   ```

   Password cukup huruf, angka, dan simbol ASCII. Simpan keystore dan password di dua tempat aman.
2. Aktifkan **Play App Signing** saat membuat aplikasi di Play Console. Keystore di atas hanya menjadi kunci upload.
3. Di GitHub, buka Settings → Environments, buat environment **`rilis`**, aktifkan *Required reviewers*, dan batasi ke
   branch `main`. Tambahkan secret berikut di environment itu:

| Secret | Isi |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | hasil `base64 -w0 provita-upload.jks` (macOS: `base64 -i provita-upload.jks`) |
| `ANDROID_KEYSTORE_PASSWORD` | password keystore |
| `ANDROID_KEY_ALIAS` | `upload` |
| `ANDROID_KEY_PASSWORD` | password kunci; sama dengan password keystore bila memakai perintah di atas |

4. Isi `KEBIJAKAN_PRIVASI_URL` di `env/prod.example.json` lewat commit biasa. Alur rilis menolak nilai kosong.

### Setiap rilis

1. Actions → **Rilis** → Run workflow dari `main`. Isi versi (mis. `1.0.0`) dan nomor build yang lebih besar daripada
   semua yang pernah diunggah.
2. Alur memeriksa analyze dan test, membangun AAB, lalu menolak izin baru, `targetSdk` lama, dan tanda tangan debug.
3. Unduh artefak AAB, cocokkan sidik jari SHA-256 di log dengan sertifikat upload di Play Console, lalu unggah ke
   **Internal testing** lebih dulu.

Build lokal: salin contoh ini ke `android/key.properties` (tidak di-commit).

```properties
storeFile=/path/absolut/provita-upload.jks
storePassword=…
keyAlias=upload
keyPassword=…
```

Release prod tanpa berkas itu, atau dengan isian yang kurang, **gagal dengan pesan jelas**. Dev dan staging tetap memakai
kunci debug.

## 4. Build iOS

> Belum pernah dijalankan: membutuhkan macOS dan akun Apple Developer. Anggap percobaan pertama sebagai pengujian alurnya.

1. Di Apple Developer, daftarkan App ID `id.sch.smkn2semarang.bankprovita`, buat sertifikat **Apple Distribution**, dan
   provisioning profile **App Store Connect** untuk App ID itu.
2. Ekspor sertifikat beserta kuncinya sebagai `.p12` berpassword dari Keychain Access.
3. Tambahkan secret di environment `rilis`:

| Secret | Isi |
| --- | --- |
| `IOS_CERTIFICATE_P12_BASE64` | hasil `base64` berkas `.p12` |
| `IOS_CERTIFICATE_PASSWORD` | password `.p12` |
| `IOS_PROVISIONING_PROFILE_BASE64` | hasil `base64` berkas `.mobileprovision` |

4. Jalankan **Rilis** dengan platform `ios`, unduh IPA, lalu unggah lewat Transporter ke **TestFlight** lebih dulu.

Aplikasi saat ini juga mendukung iPad, jadi App Store meminta screenshot iPad 13 inci [A8]. **[KEPUTUSAN PEMILIK]** Siapkan dan uji
di iPad, atau ubah `TARGETED_DEVICE_FAMILY` menjadi `1` (iPhone saja) sebelum rilis pertama.

## 5. Teks toko (draf)

| Kolom | Teks | Batas |
| --- | --- | --- |
| Nama | Bank Provita | 30 |
| Deskripsi singkat (Google) | Cek saldo dan mutasi tabungan Bank Mini SMKN 2 Semarang dari ponsel. | 80 |
| Subjudul (Apple) | Tabungan Bank Mini sekolah | 30 |
| Kata kunci (Apple) | tabungan,saldo,mutasi,bank mini,sekolah,siswa,rekening koran,SMKN 2 Semarang | 100 byte |
| Kategori | Keuangan (Finance) | – |

Deskripsi lengkap:

```text
Bank Provita adalah aplikasi nasabah Bank Mini SMK Negeri 2 Semarang. Siswa, guru, karyawan, dan lembaga di sekolah dapat memantau tabungannya sendiri tanpa harus datang ke teller.

Yang bisa Anda lakukan:
• Melihat saldo semua rekening
• Melihat, mencari, dan menyaring mutasi
• Mengunduh rekening koran PDF hingga 3 bulan
• Mengubah data pribadi, No. HP, dan password
• Melihat riwayat login
• Mengunci aplikasi dengan sidik jari atau wajah
• Menghapus akun login

Cara mulai:
1. Buka rekening di teller Bank Mini.
2. Siapkan NISN atau No. nasabah, nomor rekening, dan kode aktivasi dari teller.
3. Pilih Aktivasi, lengkapi data, lalu masuk dengan No. HP dan password.

Aplikasi ini hanya untuk melihat data. Setor, tarik, dan penutupan rekening dilakukan di teller. Aplikasi tidak menyediakan transfer, pembayaran, atau pinjaman.

Aplikasi ini khusus untuk nasabah Bank Mini SMK Negeri 2 Semarang.
```

Grafik yang harus dibuat: ikon 512 × 512 dan *feature graphic* untuk Google, serta screenshot ponsel untuk kedua toko. Ambil
screenshot dari flavor staging (data tiruan), jangan dari akun nasabah sungguhan.

**[KEPUTUSAN PEMILIK]** nama developer yang tampil, email dan URL dukungan, pemegang hak cipta, dan apakah nama "Bank Provita"
boleh dipakai.

## 6. Data pribadi

### Yang benar-benar dikirim aplikasi

Berdasarkan kode di commit ini. Tidak ada iklan, analitik, pelaporan crash, lokasi, kontak, kamera, atau galeri.

| Data | Kapan | Wajib |
| --- | --- | --- |
| NISN / No. nasabah, nomor rekening, kode aktivasi | Aktivasi | Ya (kode mengikuti saklar server) |
| Tempat dan tanggal lahir, jenis kelamin, alamat lengkap | Aktivasi, ubah data pribadi | Ya |
| Nama, hubungan, dan No. HP orang tua/wali | Aktivasi, ubah data pribadi | Ya untuk siswa, opsional untuk lainnya |
| No. HP, password | Aktivasi, login, ganti No. HP | Ya |
| Email | Aktivasi, ubah data pribadi | Tidak |
| Nama model perangkat dan alamat IP | Login; tersimpan di riwayat login | Ya |
| Kata kunci pencarian mutasi | Saat mencari | Tidak |

Hanya di perangkat: token login, No. HP dan nama akun terakhir (Keychain/Keystore), serta preferensi. Data sidik jari dan wajah
tidak pernah diterima aplikasi; pemeriksaannya dilakukan sistem. PDF dibagikan hanya bila nasabah memilihnya.

Saldo dan transaksi berasal dari pembukuan bank dan **ditampilkan** aplikasi, bukan dikumpulkan darinya.

### Jawaban Data safety (Google)

| Pertanyaan | Jawaban draf |
| --- | --- |
| Mengumpulkan data? | Ya |
| Membagikan ke pihak ketiga? | Tidak, **selama** penyedia hosting hanya memproses atas perintah sekolah. Pemilik memastikan |
| Terenkripsi saat dikirim? | Ya; prod hanya memakai HTTPS |
| Pengguna bisa meminta penghapusan? | Ya, dari aplikasi dan dari halaman web (bagian 1 no. 3) |
| Personal info | Name (wali), Email address (opsional), User IDs, Address, Phone number, Other info (tanggal lahir, jenis kelamin, data wali) |
| Financial info | User payment info (nomor rekening) |
| Tujuan | App functionality, Account management, Fraud prevention/security; bukan iklan atau analitik |

Kata kunci pencarian dipakai untuk satu permintaan. Bila log server web menyimpan alamat lengkap permintaan (termasuk `?q=`),
tambahkan **In-app search history** atau matikan pencatatan itu. Alamat IP tidak dipakai untuk menebak lokasi.

### Jawaban App Privacy (Apple)

Semua **Linked to you**, tujuan **App Functionality**, **tidak** untuk tracking: Name, Email Address, Phone Number, Physical Address,
Payment Info (nomor rekening), User ID, Other Data Types (tanggal lahir, jenis kelamin, data wali, model perangkat, IP). Daftar ini
harus sama dengan `ios/Runner/PrivacyInfo.xcprivacy`.

### Yang terjadi saat akun dihapus

Dihapus: akun login, password, No. HP login, riwayat login, dan semua token. Tetap disimpan: data nasabah, data pribadi, rekening,
dan transaksi. Google mengizinkan penyimpanan untuk alasan sah seperti kepatuhan hukum, asalkan dijelaskan [G3]. Apple meminta data yang
tidak wajib disimpan menurut hukum ikut dihapus [A5].

**[KEPUTUSAN PEMILIK]** Tentukan dasar dan lama penyimpanan. Data wali, alamat, dan email hanya boleh disebut "wajib disimpan" bila
memang ada dasarnya; bila tidak, backend perlu ikut menghapusnya.

### Anak di bawah umur

Nasabah termasuk siswa, dan aplikasi mengumpulkan data mereka serta data walinya.

- **Usia target (Google).** Pilih kelompok usia yang sesuai dengan nasabah sebenarnya, kira-kira 13–15, 16–17, dan 18+. Kelompok yang
  termasuk anak menurut hukum setempat terkena Families Policy [G6]. Jangan memilih 18+ saja, karena itu tidak benar.
- **Apple.** Jangan memilih kategori Kids atau *Made for Kids*. Aturan data anak [A1] 5.1.4 tetap berlaku.
- **Hukum Indonesia.** Pasal 25 UU No. 27 Tahun 2022 mensyaratkan persetujuan orang tua/wali untuk data anak [H1]. Aplikasi saat ini
  hanya meminta persetujuan pengguna; **tidak ada** langkah persetujuan wali. **[KEPUTUSAN PEMILIK]** Bersama ahli hukum, tentukan apakah
  persetujuan tertulis saat membuka rekening sudah mencukupi.

### Isi minimal kebijakan privasi

Nama lembaga dan kontak, data di tabel atas, tujuan, pihak yang menerima (mis. hosting), masa simpan, cara melihat, memperbaiki dan
menghapus data, perlindungan data anak dan wali, serta tanggal berlaku. Nama aplikasi harus disebut.

## 7. Deklarasi lain

| Formulir | Jawaban draf |
| --- | --- |
| Financial features (Google, wajib untuk semua aplikasi [G9]) | **Banking**. Bukan pinjaman, pembayaran, atau transfer. **[KEPUTUSAN PEMILIK]** pastikan sesuai status hukum Bank Mini |
| Aplikasi pemerintah (Google [G10]) | SMK negeri kemungkinan termasuk lembaga pemerintah; pemilik memastikan dan menyiapkan surat resmi sekolah |
| Iklan | Tidak ada |
| Content rating / Age rating | Tanpa kekerasan, konten dewasa, perjudian, chat, atau konten pengguna |
| Izin sensitif (Google) | Tidak ada. Izin yang ada: internet, status jaringan, biometrik |

## 8. Catatan untuk peninjau

Siapkan nasabah fiktif di produksi: nama jelas fiktif, saldo dan beberapa transaksi contoh, dan **bukan** data siswa sungguhan. Bendahara
harus memastikan transaksinya tidak mengacaukan laporan. Siapkan **dua** akun, karena peninjau bisa mencoba Hapus Akun. Pantau selama
peninjauan: 20 kali salah password mengunci login No. HP itu sampai satu jam.

Petunjuk harus berbahasa Inggris [G4]. Isi bagian dalam kurung siku; jangan commit nilainya.

```text
Bank Provita is the customer app of the school savings bank (Bank Mini) at SMK Negeri 2 Semarang, a vocational school in Indonesia. It is read-only: customers view balances and transactions. There are no payments, transfers, loans, or in-app purchases.

Sign in ("Masuk"):
  Phone number (No. HP): [DEMO PHONE]
  Password: [DEMO PASSWORD]
No one-time code or VPN is needed. The account holds sample data only.

Second demo account, for testing account deletion: [DEMO PHONE 2] / [DEMO PASSWORD 2]

Registration ("Aktivasi") is limited to existing bank customers. It needs a student or customer number, an account number, and a single-use code issued in person by a teller. Please use the demo accounts instead.

Account deletion: Profil > Hapus Akun Login. This deletes the login account and login history immediately. Bank records are kept as described in the privacy policy.
Privacy policy: Profil > Kebijakan Privasi.

Face ID / fingerprint is optional and only unlocks the app on the device.
Contact: [NAME, EMAIL, PHONE]
```

## 9. Urutan rilis

1. Backend dengan kode aktivasi sudah di produksi, `IB_KODE_AKTIVASI_WAJIB=false`.
2. Semua butir di bagian 1 selesai; isi `KEBIJAKAN_PRIVASI_URL`.
3. Jalankan **Rilis**, unggah ke Internal testing / TestFlight, dan uji di perangkat sungguhan: aktivasi, login, saldo, PDF, kunci
   biometrik, hapus akun.
4. Isi formulir toko, kirim untuk ditinjau.
5. Setelah aplikasi dan `provita-ib` yang punya kolom kode dipakai nasabah, nyalakan saklar kode aktivasi.

## Sumber

Diperiksa 17 Desember 2026, kecuali disebut lain.

- [G1] [Choose a developer account type](https://support.google.com/googleplay/android-developer/answer/13634885)
- [G2] [Prepare your app for review](https://support.google.com/googleplay/android-developer/answer/9859455)
- [G3] [App account deletion requirements](https://support.google.com/googleplay/android-developer/answer/13327111)
- [G4] [Sign in details for review](https://support.google.com/googleplay/android-developer/answer/15748846)
- [G5] [Create and set up your app](https://support.google.com/googleplay/android-developer/answer/9859152)
- [G6] [Families Policies](https://support.google.com/googleplay/android-developer/answer/9893335) dan [Target audience](https://support.google.com/googleplay/android-developer/answer/9867159)
- [G7] [Testing requirements for new personal accounts](https://support.google.com/googleplay/android-developer/answer/14151465)
- [G8] [Target API level requirements](https://support.google.com/googleplay/android-developer/answer/11926878)
- [G9] [Financial features declaration](https://support.google.com/googleplay/android-developer/answer/13849271)
- [G10] [Apps that communicate government information](https://support.google.com/googleplay/android-developer/answer/9514050)
- [G11] [Data safety section](https://support.google.com/googleplay/android-developer/answer/10787469) (bagian 6)
- [A1] [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/)
- [A2] [Platform version information](https://developer.apple.com/help/app-store-connect/reference/app-information/platform-version-information)
- [A3] [Upcoming requirements](https://developer.apple.com/support/upcoming-requirements/)
- [A4] [Third-party SDK requirements](https://developer.apple.com/support/third-party-SDK-requirements/)
- [A5] [Offering account deletion](https://developer.apple.com/help/app-review/guideline-reference/5-1-1-account-deletion)
- [A6] [Overview of export compliance](https://developer.apple.com/help/app-store-connect/manage-app-information/overview-of-export-compliance)
- [A7] [Export compliance documentation](https://developer.apple.com/help/app-store-connect/reference/app-information/export-compliance-documentation-for-encryption)
- [A8] [Screenshot specifications](https://developer.apple.com/help/app-store-connect/reference/app-information/screenshot-specifications)
- [A9] [App privacy details](https://developer.apple.com/app-store/app-privacy-details/) (bagian 6)
- [H1] [UU No. 27 Tahun 2022 di JDIH Komdigi](https://jdih.komdigi.go.id/produk_hukum/view/id/832/t/undangundang%2Bnomor%2B27%2Btahun%2B2022). Isi Pasal 25
  diketahui dari ringkasan hasil pencarian, belum dibaca dari naskah resminya.
