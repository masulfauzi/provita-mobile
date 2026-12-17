import 'package:bank_provita/core/accounts/accounts_providers.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/files/private_files.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/session/session_source.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_app.dart';

class FakeSessionSource implements SessionSource {
  final dicabut = <String>[];
  Failure? errorMe;
  Failure? errorCabut;

  @override
  Future<Nasabah> me(String token) async => errorMe == null ? siswa : throw errorMe!;

  @override
  Future<void> revoke(String token) async {
    dicabut.add(token);
    if (errorCabut != null) throw errorCabut!;
  }
}

class KeystoreRusak extends MemoryKeyValueStore {
  @override
  Future<String?> read(String key) => throw StateError('BadPaddingException');
}

void main() {
  late FakeSessionSource server;
  late MemoryKeyValueStore store;
  late FakeBiometric biometrik;

  setUp(() {
    server = FakeSessionSource();
    store = MemoryKeyValueStore();
    biometrik = FakeBiometric(available: true);
  });

  /// Aplikasi yang baru dibuka; [store] bertahan seperti Keychain/Keystore.
  Future<ProviderContainer> buka({String? biometrikUntuk, bool terpasang = true}) async {
    final container = ProviderContainer(
      overrides: [
        ...await testOverrides(
          biometric: biometrik,
          store: store,
          prefs: {'terpasang': terpasang, 'biometrik_untuk': ?biometrikUntuk},
        ),
        sessionSourceProvider.overrideWithValue(server),
      ],
      retry: (_, _) => null,
    );
    addTearDown(container.dispose);
    await container.read(sessionProvider.notifier).restore();
    return container;
  }

  Future<ProviderContainer> masuk({bool biometrikAktif = false}) async {
    final c = await buka();
    await c.read(sessionProvider.notifier).start(const Session(token: 'tok', nasabah: siswa));
    if (biometrikAktif) await c.read(preferencesProvider).setBiometrikUntuk(siswa.id);
    return c;
  }

  SessionController ctrl(ProviderContainer c) => c.read(sessionProvider.notifier);
  bool terkunci(ProviderContainer c) => c.read(appLockProvider) != null;

  test('password tidak pernah disimpan', () async {
    await masuk();
    expect(store.data.keys, unorderedEquals(['auth_token', 'saved_account']));
    expect(store.data.values.join(), isNot(contains('assword')));
  });

  group('tanpa biometrik', () {
    test('diam terlalu lama: token dicabut dan dihapus', () async {
      final c = await masuk();
      await ctrl(c).idle();
      expect(c.read(sessionProvider), isNull);
      expect(terkunci(c), isFalse);
      expect(c.read(lastLogoutReasonProvider), LogoutReason.timeout);
      expect(store.data.containsKey('auth_token'), isFalse);
      expect(server.dicabut, ['tok']);
    });

    test('aplikasi dibuka ulang: sisa token dicabut, tidak terkunci', () async {
      store.data['auth_token'] = 'sisa';
      final c = await buka();
      await pumpEventQueue();
      expect(terkunci(c), isFalse);
      expect(store.data.containsKey('auth_token'), isFalse);
      expect(server.dicabut, ['sisa']);
    });
  });

  group('dengan biometrik', () {
    test('diam terlalu lama: terkunci, token tetap, data dikosongkan dari memori', () async {
      final c = await masuk(biometrikAktif: true);
      c.listen(rekeningListProvider, (_, _) {});
      expect(await c.read(rekeningListProvider.future), isNotEmpty);
      await ctrl(c).idle();
      expect(terkunci(c), isTrue);
      expect(c.read(sessionProvider), isNull);
      expect(store.data['auth_token'], 'tok');
      expect(server.dicabut, isEmpty);
      expect(await c.read(rekeningListProvider.future), isEmpty);
      expect((c.read(privateFilesProvider) as FakePrivateFiles).dibersihkan, 1);
    });

    test('aplikasi dibuka ulang: terkunci, lalu terbuka setelah biometrik dan /me', () async {
      await masuk(biometrikAktif: true);
      final c = await buka(biometrikUntuk: siswa.id);
      expect(terkunci(c), isTrue);
      expect(c.read(appLockProvider)!.nama, siswa.nama);
      expect(await ctrl(c).unlock(), isNull);
      expect(terkunci(c), isFalse);
      expect(c.read(sessionProvider)!.token, 'tok');
    });

    test('biometrik gagal atau tidak tersedia: tetap terkunci', () async {
      final c = await masuk(biometrikAktif: true);
      await ctrl(c).idle();
      biometrik.result = false;
      expect(await ctrl(c).unlock(), isNotNull);
      biometrik.available = false;
      expect(await ctrl(c).unlock(), contains('password'));
      expect(terkunci(c), isTrue);
      expect(c.read(sessionProvider), isNull);
    });

    test('token kedaluwarsa atau dicabut: ke login', () async {
      final c = await masuk(biometrikAktif: true);
      await ctrl(c).idle();
      server.errorMe = const Failure.unauthorized();
      expect(await ctrl(c).unlock(), isNull);
      expect(terkunci(c), isFalse);
      expect(c.read(sessionProvider), isNull);
      expect(c.read(lastLogoutReasonProvider), LogoutReason.unauthorized);
      expect(store.data.containsKey('auth_token'), isFalse);
    });

    test('tanpa internet: tetap terkunci dan token tidak hilang', () async {
      final c = await masuk(biometrikAktif: true);
      await ctrl(c).idle();
      server.errorMe = const Failure.network();
      expect(await ctrl(c).unlock(), contains('Koneksi'));
      expect(terkunci(c), isTrue);
      expect(store.data['auth_token'], 'tok');
      server.errorMe = null;
      expect(await ctrl(c).unlock(), isNull);
      expect(c.read(sessionProvider), isNotNull);
    });

    test('memilih password dari layar kunci mencabut token', () async {
      final c = await masuk(biometrikAktif: true);
      await ctrl(c).idle();
      await ctrl(c).end();
      expect(terkunci(c), isFalse);
      expect(server.dicabut, ['tok']);
      expect(store.data.containsKey('auth_token'), isFalse);
    });
  });

  test('logout manual selalu mencabut dan menghapus, juga saat biometrik aktif atau offline', () async {
    final c = await masuk(biometrikAktif: true);
    server.errorCabut = const Failure.network();
    await ctrl(c).end();
    expect(c.read(sessionProvider), isNull);
    expect(terkunci(c), isFalse);
    expect(server.dicabut, ['tok']);
    expect(store.data.containsKey('auth_token'), isFalse);
    expect(store.data.containsKey('saved_account'), isTrue);
  });

  test('login akun lain mematikan biometrik milik akun sebelumnya', () async {
    final c = await masuk(biometrikAktif: true);
    await ctrl(c).end();
    await ctrl(c).start(
      Session(
        token: 'b',
        nasabah: siswa.copyWith(id: 'lain'),
      ),
    );
    expect(c.read(preferencesProvider).biometrikUntuk, isNull);
  });

  test('akun dihapus: semua jejak lokal hilang', () async {
    final c = await masuk(biometrikAktif: true);
    await ctrl(c).end(LogoutReason.accountDeleted);
    expect(store.data, isEmpty);
    expect(c.read(preferencesProvider).biometrikUntuk, isNull);
  });

  test('pemasangan baru membuang sisa Keychain iOS', () async {
    store.data['auth_token'] = 'lama';
    final c = await buka(terpasang: false, biometrikUntuk: siswa.id);
    expect(terkunci(c), isFalse);
    expect(store.data, isEmpty);
    expect(c.read(preferencesProvider).terpasang, isTrue);
  });

  test('penyimpanan aman rusak: aplikasi tetap terbuka ke login', () async {
    store = KeystoreRusak();
    final c = await buka(biometrikUntuk: siswa.id);
    expect(terkunci(c), isFalse);
    expect(c.read(sessionProvider), isNull);
  });
}
