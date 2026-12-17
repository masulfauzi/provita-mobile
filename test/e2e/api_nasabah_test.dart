@Tags(['e2e'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/features/auth/domain/auth_repository.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';
import 'package:bank_provita/features/auth/presentation/providers/auth_providers.dart';
import 'package:bank_provita/features/profile/domain/profile_repository.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';
import 'panel_teller.dart';

/// Repository sungguhan terhadap backend `provita-web` lokal dengan seeder
/// `APP_ENV=local` yang **baru** (data berubah selama test). Dilewati kecuali:
///
/// `flutter test test/e2e --dart-define=E2E_API=http://127.0.0.1:8000/api/v1`
///
/// Bila server memakai `IB_KODE_AKTIVASI_WAJIB=true`, tambahkan
/// `--dart-define=E2E_TELLER_PASSWORD=<SEED_TELLER_PASSWORD>`: kode diterbitkan lewat panel teller.
const _api = String.fromEnvironment('E2E_API');
const _passwordTeller = String.fromEnvironment('E2E_TELLER_PASSWORD');
const _kodeWajib = _passwordTeller != '';

void main() {
  if (_api.isEmpty) {
    test('E2E backend lokal', () {}, skip: 'Isi --dart-define=E2E_API untuk menjalankan');
    return;
  }
  // Test mengubah dan menghapus data: jangan pernah menyentuh server lain.
  if (!{'127.0.0.1', 'localhost', '10.0.2.2'}.contains(Uri.parse(_api).host)) {
    throw StateError('E2E hanya boleh ke backend lokal, bukan $_api');
  }

  setUpAll(() => HttpOverrides.global = null);

  Future<ProviderContainer> perangkat() async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        env: testEnv.copyWith(dataSource: DataSource.api, apiBaseUrl: _api),
        biometric: FakeBiometric(available: true),
      ),
      retry: (_, _) => null,
    );
    addTearDown(c.dispose);
    return c;
  }

  AuthRepository auth(ProviderContainer c) {
    c.listen(authRepositoryProvider, (_, _) {});
    return c.read(authRepositoryProvider);
  }

  ProfileRepository profil(ProviderContainer c) {
    c.listen(profileRepositoryProvider, (_, _) {});
    return c.read(profileRepositoryProvider);
  }

  AccountsRepository rekening(ProviderContainer c) => c.read(accountsRepositoryProvider);

  Failure gagal(Result<Object?> r) => (r as Err).failure;

  Future<ProviderContainer> masuk(String noHp, String password) async {
    final c = await perangkat();
    final s = (await auth(c).login(noHp: noHp, password: password)).getOrThrow();
    await c.read(sessionProvider.notifier).start(s);
    return c;
  }

  Future<String?> kodeAyu({bool ganti = false}) async =>
      _kodeWajib ? await PanelTeller(_api, _passwordTeller).terbitkanKode('Ayu Lestari', ganti: ganti) : null;

  const rizky = '081234567890';
  const awal = 'Provita2026';
  const data = DataPribadi({
    'tempat_lahir': 'Semarang', 'tanggal_lahir': '2010-02-03', 'jenis_kelamin': 'P', //
    'alamat_jalan': 'Jl. Contoh 1', 'rt': '3', 'rw': '5', 'kelurahan': 'Karangkidul',
    'kecamatan': 'Semarang Tengah', 'kota': 'Kota Semarang', 'kode_pos': '50136',
    'wali_nama': 'Slamet', 'wali_hubungan': 'ayah', 'wali_hp': '081298765432',
  });

  AktivasiInput input({DataPribadi isi = data, String hp = '081311112222', String ulangi = '081311112222'}) =>
      AktivasiInput(
        data: isi,
        noHp: hp,
        ulangiNoHp: ulangi,
        password: 'Ayu2026ok',
        ulangiPassword: 'Ayu2026ok',
        persetujuan: true,
      );

  test('aktivasi: cek gagal, cek berhasil, error per field, berhasil, tidak bisa diulang', () async {
    final c = await perangkat();
    final repo = auth(c);
    Future<Result<HasilCekAktivasi>> cek(String? kode, [String rek = '25039']) =>
        repo.cekAktivasi(identitas: '0090025039', noRekening: rek, kodeAktivasi: kode);
    final kode = await kodeAyu();
    if (_kodeWajib) {
      final kosong = gagal(await cek(null));
      expect(kosong.fieldErrors.keys, ['kode_aktivasi']);
      expect(kosong.sisaPercobaan, isNull);
    }
    final salah = gagal(await cek(kode, '999'));
    expect(salah.fieldErrors.keys, ['identitas']);
    expect(salah.sisaPercobaan, 4);

    var hasil = (await cek(kode)).getOrThrow();
    if (_kodeWajib) {
      // Teller menerbitkan kode baru di antara kedua langkah: token langkah 1 ikut gugur.
      final pengganti = await kodeAyu(ganti: true);
      final gugur = gagal(await repo.aktivasi(token: hasil.token, input: input()));
      expect(gugur.kode, KodeError.verifikasiDiperlukan);
      final lama = gagal(await cek(kode));
      expect(lama.fieldErrors['identitas'], contains('dan kode aktivasi'));
      hasil = (await cek(pengganti)).getOrThrow();
    }
    expect(hasil.nama, 'Ayu Lestari');
    expect(hasil.wajibWali, isTrue);
    expect(hasil.sisaWaktu.inMinutes, inInclusiveRange(14, 15));

    final tokenSalah = await repo.aktivasi(token: '${hasil.token}x', input: input());
    expect(gagal(tokenSalah).kode, KodeError.verifikasiDiperlukan);

    final tanpaWali = DataPribadi({...data.nilai, 'wali_nama': null, 'kode_pos': '12'});
    final tidakValid = gagal(
      await repo.aktivasi(
        token: hasil.token,
        input: input(isi: tanpaWali, hp: rizky, ulangi: '081300000000'),
      ),
    );
    expect(
      tidakValid.fieldErrors.keys,
      unorderedEquals(['kode_pos', 'wali_nama', 'no_hp', 'no_hp_confirmation']),
    );

    // Token tidak hangus karena validasi gagal.
    expect((await repo.aktivasi(token: hasil.token, input: input())).getOrThrow(), '081311112222');
    expect(gagal(await cek(_kodeWajib ? 'ZZZZ2222' : null)).kode, KodeError.sudahAktivasi);

    final s = (await repo.login(noHp: '+62 813-1111-2222', password: 'Ayu2026ok')).getOrThrow();
    expect(s.nasabah.jenis, JenisNasabah.siswa);
  });

  test('login salah membawa sisa percobaan, lalu 429 dengan retry_after', () async {
    final repo = auth(await perangkat());
    for (final sisa in [4, 3, 2, 1, 0]) {
      final f = gagal(await repo.login(noHp: '081299990000', password: 'salah1234'));
      expect((f.message, f.sisaPercobaan), ('No. HP atau password salah.', sisa));
    }
    final f = gagal(await repo.login(noHp: '081299990000', password: 'salah1234'));
    expect(f.type, FailureType.rateLimited);
    expect(f.retryAfter!.inSeconds, inInclusiveRange(1, 60));
  });

  group('data rekening', () {
    test('me, rekening, dan transaksi terakhir', () async {
      final c = await masuk(rizky, awal);
      final me = await c.read(sessionSourceProvider).me(c.read(sessionProvider)!.token);
      expect((me.nama, me.nis, me.kelas), ('Rizky Ramadhan', '25041', 'XII TJKT 3'));
      final rek = (await rekening(c).getRekening()).getOrThrow().single;
      expect((rek.nomor, rek.utama, rek.aktif), ('25041', true, true));
      // Seeder: 250+100−50+75−25+150+20 ribu.
      expect(rek.saldoSen, 52000000);
      final terakhir = (await rekening(c).getTransaksiTerakhir(limit: 3)).getOrThrow();
      expect(terakhir, hasLength(3));
      expect(terakhir.every((t) => t.rekeningId == rek.id), isTrue);
      expect(terakhir.first.nominalSen, 2000000);
      expect(terakhir.first.saldoSetelahSen, rek.saldoSen);
      expect(terakhir.first.petugas, 'Sistem');
    });

    test('mutasi: halaman, filter, pencarian, ringkasan, dan rentang', () async {
      final c = await masuk(rizky, awal);
      final rek = (await rekening(c).getRekening()).getOrThrow().single;
      final periode = Periode.tigaBulanTerakhir(sekarangWib());
      MutasiQuery q({int page = 1, ArahTransaksi? arah, KategoriTransaksi? kategori, String cari = ''}) =>
          MutasiQuery(
            rekeningId: rek.id,
            periode: periode,
            arah: arah,
            kategori: kategori,
            cari: cari,
            page: page,
            perPage: 3,
          );
      Future<MutasiPage> ambil(MutasiQuery q) async => (await rekening(c).getMutasi(q)).getOrThrow();

      final ids = <String>[];
      for (var page = 1; ; page++) {
        final p = await ambil(q(page: page));
        ids.addAll(p.items.map((t) => t.id));
        if (!p.hasMore) break;
      }
      expect(ids.toSet(), hasLength(7));
      expect(ids, hasLength(7));

      final semua = await ambil(q());
      final keluar = await ambil(q(arah: ArahTransaksi.keluar));
      expect(keluar.total, 2);
      expect(keluar.items.every((t) => !t.masuk), isTrue);
      expect((await ambil(q(kategori: KategoriTransaksi.setoranTunai))).total, 5);
      expect((await ambil(q(kategori: KategoriTransaksi.bunga))).items, isEmpty);
      expect((await ambil(q(cari: 'PENARIKAN'))).total, 2);
      expect((await ambil(q(cari: '%'))).total, 0);
      expect((await ambil(q(cari: semua.items.first.referensi))).total, greaterThan(0));
      expect(keluar.ringkasan.totalMasukSen, semua.ringkasan.totalMasukSen);
      expect(semua.ringkasan.saldoAkhirSen, rek.saldoSen);

      final panjang = Periode(dari: periode.dari.subtract(const Duration(days: 1)), sampai: periode.sampai);
      final ditolak = await rekening(c).getMutasi(MutasiQuery(rekeningId: rek.id, periode: panjang));
      expect(gagal(ditolak).fieldErrors['dari'], 'Rentang tanggal maksimal 3 bulan.');
    });

    test('batas 3 bulan aplikasi sama persis dengan server untuk tiap akhir bulan', () async {
      final c = await masuk(rizky, awal);
      final rek = (await rekening(c).getRekening()).getOrThrow().single;
      for (final sampai in [DateTime(2026, 5, 31), DateTime(2026, 11, 30), DateTime(2024, 5, 30)]) {
        final pas = Periode(dari: Periode.batasAwal(sampai), sampai: sampai);
        final lebih = Periode(
          dari: DateTime(pas.dari.year, pas.dari.month, pas.dari.day - 1),
          sampai: sampai,
        );
        expect(
          (await rekening(c).getMutasi(MutasiQuery(rekeningId: rek.id, periode: pas))).isSuccess,
          isTrue,
        );
        expect(lebih.melebihiBatas, isTrue);
        expect(
          (await rekening(c).getMutasi(MutasiQuery(rekeningId: rek.id, periode: lebih))).isSuccess,
          isFalse,
        );
      }
    });

    test('PDF rekening koran; rekening orang lain 404; rentang salah tetap JSON', () async {
      final c = await masuk(rizky, awal);
      final rek = (await rekening(c).getRekening()).getOrThrow().single;
      final periode = Periode.tigaBulanTerakhir(sekarangWib());
      final koran = (await rekening(c).unduhRekeningKoran(rek, periode)).getOrThrow();
      expect(ascii.decode(koran.bytes.sublist(0, 5)), '%PDF-');
      expect(koran.bytes.length, greaterThan(1000));
      final salah = await rekening(c)
          .unduhRekeningKoran(rek, Periode(dari: DateTime(2020), sampai: periode.sampai));
      expect(gagal(salah).message, 'Rentang tanggal maksimal 3 bulan.');

      final lain = await masuk('081234567891', awal);
      expect(gagal(await rekening(lain).unduhRekeningKoran(rek, periode)).type, FailureType.notFound);
    });
  });

  test('profil: lihat, ubah, dan error per field', () async {
    final c = await masuk('081234567891', awal);
    final p = (await profil(c).getProfil()).getOrThrow();
    expect(p.data['kota'], 'Kota Semarang');
    expect(p.riwayatLogin, isNotEmpty);
    final baru = DataPribadi({...p.data.nilai, 'kode_pos': '50199', 'email': 'bagas@example.com'});
    expect((await profil(c).simpanProfil(baru)).getOrThrow().data['kode_pos'], '50199');
    expect((await profil(c).getProfil()).getOrThrow().data['email'], 'bagas@example.com');
    final salah = await profil(c).simpanProfil(DataPribadi({...baru.nilai, 'rt': 'x', 'wali_hp': '123'}));
    expect(gagal(salah).fieldErrors.keys, unorderedEquals(['rt', 'wali_hp']));
  });

  test('ganti password mencabut perangkat lain; ganti No. HP; token lama → login', () async {
    final hpA = await masuk(rizky, awal);
    final hpB = await masuk(rizky, awal);
    final salah = await profil(hpA).gantiPassword(lama: 'x', baru: '25041', ulangi: 'y');
    expect(
      gagal(salah).fieldErrors.keys,
      unorderedEquals(['password_lama', 'password', 'password_confirmation']),
    );
    (await profil(hpA).gantiPassword(lama: awal, baru: 'Baru2026x', ulangi: 'Baru2026x')).getOrThrow();
    expect((await rekening(hpA).getRekening()).isSuccess, isTrue);

    // Perangkat B: 401 otomatis mengakhiri sesinya.
    expect(gagal(await rekening(hpB).getRekening()).type, FailureType.unauthorized);
    await pumpEventQueue();
    expect(hpB.read(sessionProvider), isNull);
    expect(hpB.read(lastLogoutReasonProvider), LogoutReason.unauthorized);

    final dipakai = await profil(hpA)
        .gantiNoHp(password: 'Baru2026x', noHp: '081234567891', ulangi: '081234567891');
    expect(gagal(dipakai).fieldErrors['no_hp'], 'No. HP sudah dipakai akun lain.');
    final ganti = await profil(hpA)
        .gantiNoHp(password: 'Baru2026x', noHp: '+6285700001111', ulangi: '085700001111');
    expect(ganti.getOrThrow(), '085700001111');
    expect((await auth(hpB).login(noHp: rizky, password: 'Baru2026x')).isSuccess, isFalse);
    expect((await auth(hpB).login(noHp: '085700001111', password: 'Baru2026x')).isSuccess, isTrue);
  });

  test('kunci biometrik terhadap server: buka dengan /me, lalu token dicabut → login', () async {
    final c = await masuk('081234567891', awal);
    final token = c.read(sessionProvider)!.token;
    await c.read(preferencesProvider).setBiometrikUntuk(c.read(sessionProvider)!.nasabah.id);
    final ctrl = c.read(sessionProvider.notifier);
    await ctrl.idle();
    expect(await ctrl.unlock(), isNull);
    expect(c.read(sessionProvider)!.token, token);

    await ctrl.idle();
    await c.read(sessionSourceProvider).revoke(token);
    expect(await ctrl.unlock(), isNull);
    expect(c.read(sessionProvider), isNull);
    expect(c.read(appLockProvider), isNull);
    expect(c.read(lastLogoutReasonProvider), LogoutReason.unauthorized);
  });

  test('logout manual mencabut token di server', () async {
    final c = await masuk('081234567891', awal);
    final token = c.read(sessionProvider)!.token;
    await c.read(sessionProvider.notifier).end();
    await expectLater(c.read(sessionSourceProvider).me(token), throwsA(isA<Object>()));
  });

  test('hapus akun: password salah ditolak, lalu akun hilang tetapi rekening bisa diaktivasi lagi', () async {
    final c = await masuk('081311112222', 'Ayu2026ok');
    final token = c.read(sessionProvider)!.token;
    final sebelum = (await rekening(c).getRekening()).getOrThrow();
    final salah = await profil(c).hapusAkun(password: 'salah');
    expect(gagal(salah).fieldErrors.keys, ['password']);
    final pesan = (await profil(c).hapusAkun(password: 'Ayu2026ok')).getOrThrow();
    expect(pesan, contains('sudah dihapus'));
    expect(pesan, contains(_kodeWajib ? 'minta kode aktivasi baru ke teller' : 'aktivasi lagi kapan saja'));
    await c.read(sessionProvider.notifier).end(LogoutReason.accountDeleted);
    expect((await auth(c).login(noHp: '081311112222', password: 'Ayu2026ok')).isSuccess, isFalse);
    final lagi = await auth(c)
        .cekAktivasi(identitas: '0090025039', noRekening: '25039', kodeAktivasi: await kodeAyu());
    expect(lagi.getOrThrow().nama, 'Ayu Lestari');

    // Aktivasi ulang membuka rekening dan saldo yang sama; token lama tetap mati.
    (await auth(c).aktivasi(token: lagi.getOrThrow().token, input: input())).getOrThrow();
    final baru = await masuk('081311112222', 'Ayu2026ok');
    final sesudah = (await rekening(baru).getRekening()).getOrThrow();
    expect(sesudah.map((r) => (r.id, r.saldoSen)).toList(), sebelum.map((r) => (r.id, r.saldoSen)).toList());
    await expectLater(c.read(sessionSourceProvider).me(token), throwsA(isA<Object>()));
  });

  test('password saat ini salah 20 kali: 429 sampai satu jam untuk ketiga layar akun', () async {
    final c = await masuk('081234567891', awal);
    // Batas lain (10 permintaan per menit) bisa lebih dulu menjawab 429: tunggu lalu lanjutkan.
    var salah = 0;
    late Failure f;
    while (true) {
      f = gagal(await profil(c).hapusAkun(password: 'salah'));
      if (f.type == FailureType.rateLimited) {
        if (f.retryAfter! > const Duration(minutes: 1)) break;
        await Future<void>.delayed(f.retryAfter! + const Duration(seconds: 1));
        continue;
      }
      expect(f.fieldErrors.keys, ['password']);
      salah++;
      expect(salah, lessThanOrEqualTo(20));
    }
    expect(salah, 20);
    expect(f.retryAfter!.inSeconds, inInclusiveRange(61, 3600));
    await Future<void>.delayed(const Duration(seconds: 61));
    final hp = await profil(c).gantiNoHp(password: awal, noHp: '085700002222', ulangi: '085700002222');
    final pw = await profil(c).gantiPassword(lama: awal, baru: 'Baru2026x', ulangi: 'Baru2026x');
    for (final r in <Result<Object?>>[hp, pw]) {
      expect(gagal(r).type, FailureType.rateLimited);
      expect(gagal(r).retryAfter!.inSeconds, inInclusiveRange(61, 3600));
    }
    // Sesi yang sudah ada tidak terganggu.
    expect((await rekening(c).getRekening()).isSuccess, isTrue);
  }, timeout: const Timeout(Duration(minutes: 6)));
}
