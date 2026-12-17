import 'dart:async';

import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/entities/saved_account.dart';
import 'package:bank_provita/core/entities/session.dart';
import 'package:bank_provita/core/files/private_files.dart';
import 'package:bank_provita/core/logging/app_logger.dart';
import 'package:bank_provita/core/mock/mock_nasabah_store.dart';
import 'package:bank_provita/core/mock/mock_providers.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/network/guard.dart';
import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/security/biometric_service.dart';
import 'package:bank_provita/core/session/session_source.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'package:bank_provita/core/entities/session.dart';

/// Sesi login aktif (`null` = belum login **atau** terkunci). Dibagi ke semua
/// fitur lewat core; data nasabah hanya dimuat selama ada sesi.
final sessionProvider = NotifierProvider<SessionController, Session?>(SessionController.new);

final sessionSourceProvider = Provider<SessionSource>(
  (ref) => ref.watch(envProvider).useMock
      ? SessionMockSource(MockNasabahStore(ref.watch(mockServerProvider)))
      : SessionRemoteSource(() => ref.read(dioProvider)),
);

/// Aplikasi terkunci: token masih tersimpan di Keychain/Keystore, tetapi isi
/// aplikasi baru terbuka setelah biometrik berhasil dan token diperiksa server.
class KunciAplikasi {
  const new({this.nama, this.mintaOtomatis = true});
  final String? nama;

  /// Langsung memunculkan dialog biometrik saat layar kunci tampil.
  final bool mintaOtomatis;
}

final appLockProvider = NotifierProvider<AppLock, KunciAplikasi?>(AppLock.new);

class AppLock extends Notifier<KunciAplikasi?> {
  @override
  KunciAplikasi? build() => null;
  void set(KunciAplikasi? value) => state = value;
}

/// Alasan logout terakhir, ditampilkan sekali di layar login.
final lastLogoutReasonProvider = NotifierProvider<LastLogoutReason, LogoutReason?>(LastLogoutReason.new);

class LastLogoutReason extends Notifier<LogoutReason?> {
  @override
  LogoutReason? build() => null;
  void set(LogoutReason? reason) => state = reason;
}

/// Pesan server tentang logout terakhir (hapus akun), pengganti teks bawaan di layar login.
final pesanLogoutProvider = NotifierProvider<PesanLogout, String?>(PesanLogout.new);

class PesanLogout extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? pesan) => state = pesan;
}

class SessionController extends Notifier<Session?> {
  @override
  Session? build() => null;

  SecureStore get _store => ref.read(secureStoreProvider);
  Preferences get _prefs => ref.read(preferencesProvider);
  AppLock get _lock => ref.read(appLockProvider.notifier);

  bool get _terkunci => ref.read(appLockProvider) != null;

  /// Dipanggil sekali sebelum aplikasi tampil. Sisa token dari pemakaian
  /// sebelumnya membuat aplikasi terkunci (biometrik aktif) atau dicabut.
  Future<void> restore() async {
    try {
      // Keychain iOS bertahan setelah aplikasi dihapus; pemasangan baru mulai bersih.
      if (!_prefs.terpasang) {
        await _store.clear();
        await _prefs.setTerpasang();
        return;
      }
      final token = await _store.readToken();
      if (token == null) return;
      if (_prefs.biometrikUntuk != null) {
        _lock.set(KunciAplikasi(nama: (await _store.readSavedAccount())?.nama));
        return;
      }
      await _store.deleteToken();
      unawaited(_revoke(token));
    } on Object catch (e) {
      // Keystore rusak (mis. setelah pemulihan cadangan): anggap belum login.
      AppLogger.w('Penyimpanan aman tidak terbaca', e.runtimeType);
      await _store.clear().catchError((Object _) {});
    }
  }

  Future<void> start(Session session) async {
    final n = session.nasabah;
    // Biometrik milik akun lain tidak boleh membuka akun ini.
    if (_prefs.biometrikUntuk != null && _prefs.biometrikUntuk != n.id) {
      await _prefs.setBiometrikUntuk(null);
    }
    await _store.writeToken(session.token);
    await _store.writeSavedAccount(SavedAccount(id: n.id, noHp: n.noHp, nama: n.nama));
    _activate(session);
  }

  void _activate(Session session) {
    ref.read(lastLogoutReasonProvider.notifier).set(null);
    state = session;
    _lock.set(null);
  }

  /// Memperbarui profil di sesi setelah diubah lewat aplikasi (mis. No. HP).
  Future<void> updateNasabah(Nasabah nasabah) async {
    final current = state;
    if (current == null || current.nasabah.id != nasabah.id) return;
    state = current.copyWith(nasabah: nasabah);
    await _store.writeSavedAccount(SavedAccount(id: nasabah.id, noHp: nasabah.noHp, nama: nasabah.nama));
  }

  /// Diam terlalu lama: kunci bila biometrik aktif, selain itu keluar.
  Future<void> idle({bool mintaOtomatis = false}) async {
    final current = state;
    if (current == null) return;
    if (_prefs.biometrikUntuk != current.nasabah.id) return await end(LogoutReason.timeout);
    // Kunci dipasang sebelum sesi dikosongkan agar router tidak sempat ke login.
    _lock.set(KunciAplikasi(nama: current.nasabah.nama, mintaOtomatis: mintaOtomatis));
    state = null;
    await ref.read(privateFilesProvider).clear();
  }

  /// Membuka kunci: biometrik, lalu token diperiksa server. Mengembalikan
  /// `null` bila berhasil atau sesi ternyata sudah berakhir (pindah ke login).
  Future<String?> unlock() async {
    if (!_terkunci) return null;
    final bio = ref.read(biometricServiceProvider);
    if (!await bio.isAvailable()) {
      return 'Biometrik tidak tersedia di perangkat ini. Masuk dengan password.';
    }
    if (!await bio.authenticate('Buka kunci Bank Provita')) {
      return 'Verifikasi biometrik belum berhasil.';
    }
    final token = await _store.readToken();
    if (token == null) {
      await end(LogoutReason.unauthorized);
      return null;
    }
    final result = await guardCall(() => ref.read(sessionSourceProvider).me(token));
    // Sementara menunggu, pengguna bisa saja memilih masuk dengan password.
    if (!_terkunci) return null;
    switch (result) {
      case Success(:final value):
        _activate(Session(token: token, nasabah: value));
        return null;
      case Err(:final failure) when failure.type == FailureType.unauthorized:
        await end(LogoutReason.unauthorized);
        return null;
      case Err(:final failure):
        return failure.message;
    }
  }

  /// Mengakhiri sesi (juga dari keadaan terkunci): token lokal dihapus dan layar
  /// pindah ke login lebih dulu, lalu token dicabut di server.
  Future<void> end([LogoutReason reason = LogoutReason.manual, String? pesan]) async {
    if (state == null && !_terkunci) return;
    final memori = state?.token;
    // Sebelum pindah layar, agar login tidak lagi mengisi No. HP yang dihapus.
    if (reason == LogoutReason.accountDeleted) {
      await _store.deleteSavedAccount();
      await _prefs.setBiometrikUntuk(null);
    }
    ref.read(lastLogoutReasonProvider.notifier).set(reason);
    ref.read(pesanLogoutProvider.notifier).set(pesan);
    state = null;
    final token = memori ?? await _store.readToken();
    await _store.deleteToken();
    _lock.set(null);
    await ref.read(privateFilesProvider).clear();
    final masihBerlaku = reason != LogoutReason.unauthorized && reason != LogoutReason.accountDeleted;
    if (token != null && masihBerlaku) await _revoke(token);
  }

  Future<void> _revoke(String token) async {
    try {
      await ref.read(sessionSourceProvider).revoke(token);
    } on Object catch (e) {
      // Tanpa internet token tidak bisa dicabut; ia kedaluwarsa sendiri di server.
      AppLogger.w('Gagal mencabut token di server', e.runtimeType);
    }
  }
}
