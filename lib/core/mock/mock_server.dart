import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:bank_provita/core/mock/mock_scenario.dart';
import 'package:bank_provita/core/result/failure.dart';
import 'package:flutter/services.dart';

export 'mock_scenario.dart';

/// "Server" tiruan: memuat JSON dari `assets/mock`, memberi delay acak
/// 300–800 ms, mensimulasikan skenario error, dan menyimpan state in-memory
/// (saldo setelah bayar, notifikasi dibaca, PIN baru, dll.) sampai di-reset.
class MockServer {
  new({
    AssetBundle? bundle,
    Random? random,
    this.minDelay = const Duration(milliseconds: 300),
    this.maxDelay = const Duration(milliseconds: 800),
    DateTime Function()? clock,
    this.scenario = MockScenario.normal,
  }) : _bundle = bundle ?? rootBundle,
       _random = random ?? Random(),
       now = clock ?? DateTime.now;

  final AssetBundle _bundle;
  final Random _random;
  final Duration minDelay;
  final Duration maxDelay;
  final DateTime Function() now;

  MockScenario scenario;

  /// Meniru saklar server `IB_KODE_AKTIVASI_WAJIB` (bawaan mati); diubah dari dev panel.
  bool kodeAktivasiWajib = false;

  final Map<String, Object?> _jsonCache = {};
  final Map<String, Object?> _state = {};

  /// Memuat `assets/mock/<path>` (mis. `accounts/rekening.json`).
  Future<Object?> loadJson(String path) async {
    if (_jsonCache.containsKey(path)) return _jsonCache[path];
    final raw = await _bundle.loadString('assets/mock/$path', cache: false);
    return _jsonCache[path] = jsonDecode(raw);
  }

  Future<List<Map<String, dynamic>>> loadList(String path) async =>
      ((await loadJson(path))! as List).cast<Map<String, dynamic>>();

  Future<Map<String, dynamic>> loadMap(String path) async => (await loadJson(path))! as Map<String, dynamic>;

  /// State in-memory yang bertahan selama aplikasi berjalan.
  T state<T>(String key, T Function() init) => (_state[key] ??= init()) as T;
  void setState(String key, Object? value) => _state[key] = value;

  /// Menghapus semua perubahan (dipakai tombol "Reset data" di dev panel).
  void reset() {
    _state.clear();
    _jsonCache.clear();
  }

  Duration get nextDelay {
    final range = maxDelay.inMilliseconds - minDelay.inMilliseconds;
    if (range <= 0) return minDelay;
    return minDelay + Duration(milliseconds: _random.nextInt(range + 1));
  }

  /// Membungkus satu "request": delay, lalu gagal bila skenario koneksi error.
  Future<T> request<T>(FutureOr<T> Function() body) async {
    final delay = nextDelay;
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (scenario == MockScenario.koneksiError) throw const Failure.network();
    return await body();
  }

  bool get isEmptyScenario => scenario == MockScenario.kosong;

  int _nomorToken = 0;

  /// Token tiruan; selalu unik.
  String issueToken(String userId) =>
      'mock-$userId-${now().millisecondsSinceEpoch.toRadixString(36)}x${_nomorToken++}';
}
