/// Sumber data aplikasi: data tiruan lokal atau API Laravel.
enum DataSource { mock, api }

/// Konfigurasi per flavor, dibaca dari `--dart-define-from-file=env/<flavor>.json`.
class Env {
  const new({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.dataSource,
    required this.enableDevPanel,
    this.enableSimulasi = false,
    this.kebijakanPrivasiUrl = '',
  });

  factory fromEnvironment(String flavor) {
    const dataSource = String.fromEnvironment('DATA_SOURCE', defaultValue: 'mock');
    return Env(
      flavor: flavor,
      appName: const String.fromEnvironment('APP_NAME', defaultValue: 'Bank Provita'),
      apiBaseUrl: const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:8000/api/v1'),
      dataSource: dataSource == 'api' ? DataSource.api : DataSource.mock,
      enableDevPanel: const bool.fromEnvironment('ENABLE_DEV_PANEL'),
      // ignore: avoid_redundant_argument_values, nilainya dari --dart-define.
      enableSimulasi: const bool.fromEnvironment('ENABLE_SIMULASI'),
      // ignore: avoid_redundant_argument_values, nilainya dari --dart-define.
      kebijakanPrivasiUrl: const String.fromEnvironment('KEBIJAKAN_PRIVASI_URL'),
    );
  }

  /// `dev`, `staging`, atau `prod`.
  final String flavor;
  final String appName;
  final String apiBaseUrl;
  final DataSource dataSource;
  final bool enableDevPanel;

  /// Permintaan `ENABLE_SIMULASI`; yang berlaku adalah [fiturSimulasi].
  final bool enableSimulasi;

  /// Halaman kebijakan privasi (wajib ada di aplikasi menurut kedua toko).
  /// Tautannya disembunyikan selama kosong; alur rilis menolak nilai kosong.
  final String kebijakanPrivasiUrl;

  /// Fitur tanpa backend (QRIS, limit, notifikasi, …) hanya boleh menyala
  /// dengan data mock dan tidak pernah di prod.
  bool get fiturSimulasi => enableSimulasi && useMock && !isProd;

  bool get isProd => flavor == 'prod';
  bool get useMock => dataSource == DataSource.mock;

  Env copyWith({
    DataSource? dataSource,
    bool? enableDevPanel,
    bool? enableSimulasi,
    String? apiBaseUrl,
    String? kebijakanPrivasiUrl,
  }) => Env(
    flavor: flavor,
    appName: appName,
    apiBaseUrl: apiBaseUrl ?? this.apiBaseUrl,
    dataSource: dataSource ?? this.dataSource,
    enableDevPanel: enableDevPanel ?? this.enableDevPanel,
    enableSimulasi: enableSimulasi ?? this.enableSimulasi,
    kebijakanPrivasiUrl: kebijakanPrivasiUrl ?? this.kebijakanPrivasiUrl,
  );
}
