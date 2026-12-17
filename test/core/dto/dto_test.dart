import 'package:bank_provita/core/dto/nasabah_dto.dart';
import 'package:bank_provita/core/dto/rekening_dto.dart';
import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/rekening.dart';
import 'package:bank_provita/core/entities/transaksi.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/contoh_api.dart';

void main() {
  group('Me', () {
    test('membaca respons token beserta nasabah', () {
      final s = sessionFromJson(tokenJson['data'] as Map<String, dynamic>);
      expect(s.token, '12|rahasia');
      expect(s.kedaluwarsa!.toUtc(), DateTime.utc(2027, 1, 16, 1));
      expect(s.nasabah.jenis, JenisNasabah.siswa);
      expect(s.nasabah.noHp, '081234567890');
      expect(s.nasabah.nomorRekening, ['25041']);
      expect(s.nasabah.loginTerakhir, DateTime(2026, 11, 9, 11, 41));
    });

    test('keempat jenis nasabah dikenali, kelas dan login_terakhir boleh null', () {
      for (final (kode, jenis) in [
        ('siswa', JenisNasabah.siswa),
        ('guru', JenisNasabah.guru),
        ('karyawan', JenisNasabah.karyawan),
        ('lembaga', JenisNasabah.lembaga),
      ]) {
        final n = nasabahFromJson({...meJson, 'jenis_nasabah': kode, 'kelas': null, 'login_terakhir': null});
        expect(n.jenis, jenis);
        expect(n.kelas, isNull);
        expect(n.loginTerakhir, isNull);
      }
    });

    test('jenis nasabah baru tidak membuat aplikasi gagal', () {
      expect(nasabahFromJson({...meJson, 'jenis_nasabah': 'alumni'}).jenis, JenisNasabah.lainnya);
    });

    test('field wajib yang hilang dianggap respons tidak dikenali', () {
      expect(() => nasabahFromJson({...meJson}..remove('id')), throwsFormatException);
    });
  });

  group('Rekening', () {
    test('saldo string dibaca ke sen tanpa pembulatan', () {
      final r = rekeningFromJson(rekeningJson);
      expect(r.saldoSen, 45528650);
      expect(r.nama, 'Tabungan Pelajar');
      expect(r.utama, isTrue);
      expect(r.tanggalBuka, DateTime(2026, 3, 11));
    });

    test('nominal di atas 2^53 sen tetap tepat', () {
      expect(
        rekeningFromJson({...rekeningJson, 'saldo': '90071992547409.93'}).saldoSen,
        int.parse('9007199254740993'),
      );
    });

    test('rekening ditutup dan nilai yang belum dikenal', () {
      expect(rekeningFromJson({...rekeningJson, 'status': 'ditutup'}).aktif, isFalse);
      final r = rekeningFromJson({...rekeningJson, 'produk': 'emas', 'status': 'dibekukan', 'utama': null});
      expect(r.jenis, JenisRekening.lainnya);
      expect(r.status, StatusRekening.lainnya);
      expect(r.utama, isFalse);
    });

    test('urutan: utama, aktif lain, lalu ditutup', () {
      Rekening r(String id, {String status = 'aktif', bool utama = false}) =>
          rekeningFromJson({...rekeningJson, 'id': id, 'status': status, 'utama': utama});
      final list = [r('tutup', status: 'ditutup', utama: true), r('biasa'), r('utama', utama: true)];
      expect(list.terurut.map((r) => r.id), ['utama', 'biasa', 'tutup']);
      expect(list.pilihanAwal!.id, 'utama');
      expect([list.first].pilihanAwal!.id, 'tutup');
    });
  });

  group('Mutasi', () {
    test('membaca data, meta, dan ringkasan', () {
      final page = mutasiPageFromJson(mutasiJson, rekeningId: 'rek-a');
      expect(page.hasMore, isTrue);
      expect(page.total, 2);
      expect(page.ringkasan.saldoAwalSen, 184208500);
      expect(page.ringkasan.jumlahKeluar, 11);
      final t = page.items.single;
      expect(t.rekeningId, 'rek-a');
      expect(t.nominalSen, 20000000);
      expect(t.saldoSetelahSen, 256277000);
      expect(t.petugas, 'Dewi Lestari');
    });

    test('waktu selalu WIB, apa pun zona perangkat', () {
      expect(transaksiFromJson(transaksiJson, rekeningId: 'r').waktu, DateTime(2026, 11, 11, 0, 56));
      final utc = {...transaksiJson, 'waktu': '2026-11-10T17:56:00Z'};
      expect(transaksiFromJson(utc, rekeningId: 'r').waktu, DateTime(2026, 11, 11, 0, 56));
    });

    test('ketujuh kategori backend dikenali; yang baru menjadi lainnya', () {
      const kode = [
        'setoran_tunai', 'penarikan_tunai', 'biaya_admin', 'bunga', 'pindah_buku', 'penutupan', 'koreksi', //
      ];
      final hasil = [
        for (final k in kode) transaksiFromJson({...transaksiJson, 'kategori': k}, rekeningId: 'r').kategori,
      ];
      expect(hasil.map((k) => k.kode), kode);
      expect(KategoriTransaksi.filter.map((k) => k.kode), unorderedEquals(kode));
      final baru = transaksiFromJson({...transaksiJson, 'kategori': 'zakat'}, rekeningId: 'r');
      expect(baru.kategori, KategoriTransaksi.lainnya);
    });

    test('keterangan kosong memakai nama kategori; petugas boleh null', () {
      final t = transaksiFromJson({
        ...transaksiJson,
        'keterangan': '',
        'petugas': null,
        'kategori': 'bunga',
      }, rekeningId: 'r');
      expect(t.judul, 'Bunga');
      expect(t.petugas, isNull);
    });

    test('arah tidak dikenal ditolak, bukan ditebak', () {
      expect(
        () => transaksiFromJson({...transaksiJson, 'jenis': 'debit'}, rekeningId: 'r'),
        throwsFormatException,
      );
    });

    test('mutasi terakhir membawa rekening_id sendiri', () {
      expect(transaksiFromJson({...transaksiJson, 'rekening_id': 'rek-b'}).rekeningId, 'rek-b');
      expect(() => transaksiFromJson(transaksiJson), throwsFormatException);
    });
  });

  test('Profil dengan riwayat login, lalu dikirim kembali hanya field yang boleh diubah', () {
    final p = profilFromJson(profilJson);
    expect(p.riwayatLogin, hasLength(2));
    expect(p.riwayatLogin.last.perangkat, isNull);
    expect(p.data[FieldPribadi.waliHubungan], 'ayah');
    final kirim = p.data.toJson();
    expect(kirim.keys, unorderedEquals(FieldPribadi.semua));
    expect(kirim.containsKey('no_hp'), isFalse);
    expect(profilFromJson({...profilJson}..remove('riwayat_login')).riwayatLogin, isEmpty);
  });
}
