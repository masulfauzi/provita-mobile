import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockServer server;
  late MockNasabahStore store;

  setUp(() {
    server = instantMockServer()..kodeAktivasiWajib = true;
    store = MockNasabahStore(server);
  });

  Future<Failure> gagal(String id, String rek, [String? kode]) async {
    try {
      await store.cekAktivasi(id, rek, kode);
    } on Failure catch (f) {
      return f;
    }
    return fail('seharusnya ditolak');
  }

  test('wajib: penyebab gagal tidak bisa dibedakan', () async {
    final hasil = [
      await gagal('0090025039', '25102', 'ZZZZ2222'),
      await gagal('0090025039', '999', 'AYU25K7M'),
      await gagal('0000000000', '25102', 'AYU25K7M'),
    ];
    for (final f in hasil) {
      expect(f.fieldErrors.keys, ['identitas']);
      expect(f.fieldErrors['identitas'], contains('dan kode aktivasi'));
    }
    expect(hasil.map((f) => f.sisaPercobaan), [4, 3, 4]);
  });

  test('wajib: kode kosong tidak mengurangi percobaan', () async {
    for (var i = 0; i < 6; i++) {
      final f = await gagal('0090025039', '25102');
      expect(f.fieldErrors.keys, ['kode_aktivasi']);
      expect(f.sisaPercobaan, isNull);
    }
  });

  test('wajib: akun aktif tetap 409 walau kodenya sembarang', () async {
    expect((await gagal('0075849201', '25101', 'ZZZZ2222')).kode, KodeError.sudahAktivasi);
  });

  test('wajib: setelah akun dihapus perlu kode baru', () async {
    await store.hapusAkun('nsb-004821', 'Provita2026');
    expect((await gagal('0075849201', '25101', 'AYU25K7M')).fieldErrors.keys, ['identitas']);
    final hasil = await store.cekAktivasi('0075849201', '25101', MockNasabahStore.kodeSetelahHapus);
    expect(hasil['nama'], 'Ahmad Faiz Pratama');
  });

  test('tidak wajib: kode diabaikan dan pesan lama tetap', () async {
    server.kodeAktivasiWajib = false;
    expect((await store.cekAktivasi('0090025039', '25102', 'ZZZZ2222'))['nama'], 'Ayu Lestari');
    expect(
      (await gagal('0090025039', '999')).fieldErrors['identitas'],
      'NISN/No. nasabah atau nomor rekening tidak cocok.',
    );
  });

  test('lembaga: ditolak 422 tanpa mengurangi percobaan, juga saat kode wajib', () async {
    for (final wajib in [false, true]) {
      server.kodeAktivasiWajib = wajib;
      for (var i = 0; i < 6; i++) {
        final f = await gagal('NSB-000045', '0000450001', 'ZZZZ2222');
        expect(f.fieldErrors, {
          'identitas': 'Internet Banking dan aplikasi mobile tidak tersedia untuk nasabah lembaga. Hubungi teller Bank Mini.',
        });
        expect(f.sisaPercobaan, isNull);
      }
    }
    server.kodeAktivasiWajib = false;
    expect((await gagal('000045', '999')).fieldErrors['identitas'], contains('tidak cocok'));
  });
}
