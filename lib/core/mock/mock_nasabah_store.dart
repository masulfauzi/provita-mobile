import 'package:bank_provita/core/mock/mock_server.dart';
import 'package:bank_provita/core/network/api_error.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';

/// "Backend" akun nasabah untuk mode mock: aktivasi, token, profil, password,
/// No. HP, dan hapus akun, dengan aturan dan bentuk JSON seperti provita-web.
/// Dibagi oleh fitur auth dan profil serta sesi; data awal dari
/// `assets/mock/auth/users.json`.
class MockNasabahStore {
  new(this.server);
  final MockServer server;

  static const _maksGagal = 5;
  static const _masaAktivasi = Duration(minutes: 15);
  static const _pesanLogin = 'No. HP atau password salah.';
  static const _pesanCek = 'NISN/No. nasabah atau nomor rekening tidak cocok.';
  static const _pesanCekKode =
      'Data aktivasi tidak cocok. Periksa NISN/No. nasabah, nomor rekening, dan kode aktivasi.';
  static const _pesanLembaga =
      'Internet Banking dan aplikasi mobile tidak tersedia untuk nasabah lembaga. Hubungi teller Bank Mini.';

  /// Kode "dari teller" untuk akun mock yang sudah dihapus (hapus akun).
  static const kodeSetelahHapus = 'BARU2345';

  Map<String, String> get _token => server.state('nasabah.token', () => <String, String>{});
  Set<String> get _dicabut => server.state('nasabah.dicabut', () => <String>{});

  /// Token → pemilik, batas waktu, dan kode yang dipakai di langkah 1.
  Map<String, (String, DateTime, String?)> get _aktivasi =>
      server.state('nasabah.aktivasi', () => <String, (String, DateTime, String?)>{});
  Map<String, List<DateTime>> get _gagal => server.state('nasabah.gagal', () => <String, List<DateTime>>{});

  Future<List<Map<String, dynamic>>> _users() async {
    final existing = server.state<List<Map<String, dynamic>>?>('nasabah.users', () => null);
    if (existing != null) return existing;
    final users = [
      for (final u in await server.loadList('auth/users.json'))
        {...u, 'profil': Map<String, dynamic>.of(u['profil'] as Map<String, dynamic>)},
    ];
    server.setState('nasabah.users', users);
    return users;
  }

  Future<List<String>> _nomorRekening(String id) async => [
    for (final r in (await server.loadMap('accounts/rekening.json'))[id] as List? ?? const [])
      (r as Map<String, dynamic>)['no_rekening'] as String,
  ];

  Never _tolak(int status, Map<String, dynamic> body) => throw failureFromResponse(status, body);
  Never _validasi(Map<String, String> errors, [Map<String, dynamic> tambahan = const {}]) => _tolak(422, {
    'message': errors.values.first,
    'errors': {
      for (final e in errors.entries) e.key: [e.value],
    },
    ...tambahan,
  });

  /// Bawaan 5 kali gagal per menit per kunci, seperti rate limiter server.
  void _cekBatas(String kunci, {int maks = _maksGagal, Duration jendela = const Duration(minutes: 1)}) {
    final now = server.now();
    final gagal = _gagal.putIfAbsent(kunci, () => [])..removeWhere((t) => now.difference(t) >= jendela);
    if (gagal.length >= maks) {
      final sisa = jendela - now.difference(gagal.first);
      _tolak(429, {'retry_after': sisa.inSeconds + 1});
    }
  }

  Never _catatGagal(String kunci, String field, String pesan) {
    final gagal = _gagal.putIfAbsent(kunci, () => [])..add(server.now());
    _validasi({field: pesan}, {'sisa_percobaan': _maksGagal - gagal.length});
  }

  /// Password saat ini untuk ganti password, ganti No. HP, dan hapus akun:
  /// 20 kali salah per jam, dihitung bersama.
  bool _passwordCocok(Map<String, dynamic> u, Object? password) {
    final kunci = 'konfirmasi:${u['id']}';
    _cekBatas(kunci, maks: 20, jendela: const Duration(hours: 1));
    if (password != u['password']) {
      _gagal[kunci]!.add(server.now());
      return false;
    }
    _gagal.remove(kunci);
    return true;
  }

  Future<Map<String, dynamic>> _me(Map<String, dynamic> u) async => {
    'id': u['id'],
    'nis': u['nis'],
    'nama': u['nama'],
    'nama_panggilan': (u['nama'] as String).split(' ').first,
    'kelas': u['kelas'],
    'jenis_nasabah': u['jenis_nasabah'],
    'nomor_rekening': await _nomorRekening(u['id'] as String),
    'no_hp': u['no_hp'],
    'login_terakhir': null,
  };

  Future<Map<String, dynamic>> login(String noHp, String password) async {
    final hp = normalisasiHp(noHp);
    _cekBatas('login:$hp');
    final user = (await _users())
        .where((u) => u['no_hp'] == hp && u['password'] != null && u['password'] == password)
        .firstOrNull;
    if (user == null) _catatGagal('login:$hp', 'no_hp', _pesanLogin);
    _gagal.remove('login:$hp');
    final token = server.issueToken(user['id'] as String);
    _token[token] = user['id'] as String;
    return {
      'token': token,
      'kedaluwarsa': server.now().add(const Duration(days: 30)).toIso8601String(),
      'nasabah': await _me(user),
    };
  }

  Future<Map<String, dynamic>> me(String token) async => await _me(await _pemilik(_idDariToken(token)));

  Future<void> cabutToken(String token) async => _cabut((t, _) => t == token, token);

  /// Token tetap dikenali setelah aplikasi dibuka ulang (state mock hilang),
  /// seperti token sungguhan yang bertahan di server.
  String? _idDariToken(String token) {
    if (_dicabut.contains(token)) return null;
    return _token[token] ?? RegExp(r'^mock-(.+)-[^-]+$').firstMatch(token)?.group(1);
  }

  void _cabut(bool Function(String token, String pemilik) yang, [String? token]) {
    _dicabut.addAll([..._token.entries.where((e) => yang(e.key, e.value)).map((e) => e.key), ?token]);
  }

  /// [MockServer.kodeAktivasiWajib] meniru saklar `IB_KODE_AKTIVASI_WAJIB`.
  Future<Map<String, dynamic>> cekAktivasi(
    String identitas,
    String noRekening, [
    String? kodeAktivasi,
  ]) async {
    final wajibKode = server.kodeAktivasiWajib;
    final kode = normalisasiKode(kodeAktivasi ?? '');
    final kunci = identitas.trim().toUpperCase();
    _cekBatas('cek:$kunci');
    if (wajibKode && kode.isEmpty) {
      _validasi({'kode_aktivasi': 'Kode aktivasi wajib diisi. Minta kode ke teller Bank Mini.'});
    }
    Map<String, dynamic>? cocok;
    for (final u in await _users()) {
      final nomor = u['no_nasabah'] as String;
      final sama = u['nisn'] == kunci || nomor == kunci || nomor == 'NSB-$kunci';
      if (sama && (await _nomorRekening(u['id'] as String)).contains(noRekening.trim())) cocok = u;
    }
    final pesan = wajibKode ? _pesanCekKode : _pesanCek;
    if (cocok == null) _catatGagal('cek:$kunci', 'identitas', pesan);
    if (cocok['jenis_nasabah'] == 'lembaga') _validasi({'identitas': _pesanLembaga});
    if (cocok['password'] != null) _sudahAktivasi();
    if (wajibKode && cocok['kode_aktivasi'] != kode) _catatGagal('cek:$kunci', 'identitas', pesan);
    final token = server.issueToken('aktivasi');
    final sampai = server.now().add(_masaAktivasi);
    _aktivasi[token] = (cocok['id'] as String, sampai, wajibKode ? kode : null);
    return {
      'nama': cocok['nama'],
      'kelas': cocok['kelas'],
      'jenis_nasabah': cocok['jenis_nasabah'],
      'wajib_wali': cocok['jenis_nasabah'] == 'siswa',
      'berlaku_sampai': sampai.toUtc().toIso8601String(),
      'aktivasi_token': token,
    };
  }

  Never _sudahAktivasi() => _tolak(409, {
    'message':
        'Akun sudah diaktivasi. Silakan masuk dengan No. HP dan password. '
        'Lupa password atau ganti No. HP? Hubungi teller.',
    'kode': 'SUDAH_AKTIVASI',
  });

  Never _verifikasiUlang() => _tolak(403, {
    'message':
        'Sesi aktivasi tidak ditemukan atau sudah kedaluwarsa. '
        'Ulangi verifikasi NISN/No. nasabah dan nomor rekening.',
    'kode': 'VERIFIKASI_DIPERLUKAN',
  });

  Future<String> aktivasi(Map<String, dynamic> body) async {
    final (id, sampai, kode) = _aktivasi[body['aktivasi_token']] ?? ('', DateTime(0), null);
    if (id.isEmpty || !server.now().isBefore(sampai)) _verifikasiUlang();
    final user = (await _users()).firstWhere((u) => u['id'] == id);
    if (user['password'] != null) _sudahAktivasi();
    // Kode diganti teller, atau saklar baru dinyalakan, di antara kedua langkah.
    if (server.kodeAktivasiWajib && (kode == null || user['kode_aktivasi'] != kode)) _verifikasiUlang();
    final hp = normalisasiHp('${body['no_hp'] ?? ''}');
    final errors = {
      ..._cekProfil(body, wajibWali: user['jenis_nasabah'] == 'siswa'),
      ...await _cekHp(hp, '${body['no_hp_confirmation'] ?? ''}'),
      ...await _cekPassword(user, body, hp),
      if (body['persetujuan'] != true) 'persetujuan': 'Persetujuan wajib dicentang.',
    };
    if (errors.isNotEmpty) _validasi(errors);
    _aktivasi.remove(body['aktivasi_token']);
    user
      ..['no_hp'] = hp
      ..['password'] = body['password']
      ..['kode_aktivasi'] = null;
    _simpanProfil(user, body);
    return hp;
  }

  Future<Map<String, String>> _cekHp(String hp, String ulang) async => {
    if (Validators.noHp(hp) case final String e)
      'no_hp': e
    else if ((await _users()).any((u) => u['no_hp'] == hp))
      'no_hp': 'No. HP sudah dipakai akun lain.',
    if (normalisasiHp(ulang) != hp) 'no_hp_confirmation': 'Konfirmasi No. HP tidak sama.',
  };

  Future<Map<String, String>> _cekPassword(
    Map<String, dynamic> u,
    Map<String, dynamic> body,
    String hp,
  ) async {
    final terlarang = [
      '${u['nis']}', '${u['nisn'] ?? ''}', '${u['no_nasabah']}', hp, //
      ...await _nomorRekening(u['id'] as String),
    ];
    final salah = Validators.passwordBaru(body['password'] as String?, terlarang: terlarang);
    return {
      'password': ?salah,
      if (body['password_confirmation'] != body['password'])
        'password_confirmation': 'Konfirmasi password tidak sama.',
    };
  }

  static const _wajib = {
    'tempat_lahir': 'Tempat lahir', 'tanggal_lahir': 'Tanggal lahir', 'jenis_kelamin': 'Jenis kelamin', //
    'alamat_jalan': 'Alamat', 'rt': 'RT', 'rw': 'RW', 'kelurahan': 'Kelurahan', 'kecamatan': 'Kecamatan',
    'kota': 'Kota/kabupaten', 'kode_pos': 'Kode pos',
  };
  static const _wajibWali = {
    'wali_nama': 'Nama orang tua/wali', 'wali_hubungan': 'Hubungan', 'wali_hp': 'No. HP orang tua/wali', //
  };

  Map<String, String> _cekProfil(Map<String, dynamic> body, {required bool wajibWali}) {
    String? v(String f) {
      final s = body[f]?.toString().trim() ?? '';
      return s.isEmpty ? null : s;
    }

    final wajib = {..._wajib, if (wajibWali) ..._wajibWali};
    return {
      for (final e in wajib.entries)
        if (v(e.key) == null) e.key: '${e.value} wajib diisi.',
      if (v('rt') case final String s when !RegExp(r'^\d{1,3}$').hasMatch(s)) 'rt': 'RT berisi 1–3 angka.',
      if (v('rw') case final String s when !RegExp(r'^\d{1,3}$').hasMatch(s)) 'rw': 'RW berisi 1–3 angka.',
      if (v('kode_pos') case final String s when !RegExp(r'^\d{5}$').hasMatch(s))
        'kode_pos': 'Kode pos berisi 5 angka.',
      if (v('wali_hp') case final String s when !RegExp(r'^08\d{8,11}$').hasMatch(s))
        'wali_hp': 'Format No. HP tidak valid.',
      if (v('email') case final String s when !s.contains('@')) 'email': 'Format email tidak valid.',
    };
  }

  void _simpanProfil(Map<String, dynamic> user, Map<String, dynamic> body) {
    final profil = user['profil'] as Map<String, dynamic>;
    for (final f in [..._wajib.keys, ..._wajibWali.keys, 'email']) {
      profil[f] = body[f];
    }
  }

  Future<Map<String, dynamic>> _pemilik(String? id) async =>
      (await _users()).where((u) => u['id'] == id && u['password'] != null).firstOrNull ??
      _tolak(401, const {});

  Future<Map<String, dynamic>> profil(String? id, {bool riwayat = true}) async {
    final u = await _pemilik(id);
    return {
      ...await _me(u),
      ...u['profil'] as Map<String, dynamic>,
      if (riwayat)
        'riwayat_login': [
          for (final (i, perangkat) in ['Samsung SM-A546E', 'Chrome · Windows'].indexed)
            {
              'waktu': server.now().subtract(Duration(days: i * 3, minutes: 2)).toUtc().toIso8601String(),
              'perangkat': perangkat,
              'ip': '10.10.2.${15 + i}',
            },
        ],
    };
  }

  Future<Map<String, dynamic>> simpanProfil(String? id, Map<String, dynamic> body) async {
    final u = await _pemilik(id);
    final errors = _cekProfil(body, wajibWali: u['jenis_nasabah'] == 'siswa');
    if (errors.isNotEmpty) _validasi(errors);
    _simpanProfil(u, body);
    return await profil(id, riwayat: false);
  }

  Future<void> gantiPassword(String? id, Map<String, dynamic> body, {String? tokenIni}) async {
    final u = await _pemilik(id);
    final errors = {
      if (!_passwordCocok(u, body['password_lama'])) 'password_lama': 'Password saat ini salah.',
      if (body['password'] == u['password'])
        'password': 'Password baru tidak boleh sama dengan password lama.'
      else
        ...await _cekPassword(u, body, u['no_hp'] as String),
    };
    if (errors.isNotEmpty) _validasi(errors);
    u['password'] = body['password'];
    _cabut((t, pemilik) => pemilik == id && t != tokenIni);
  }

  Future<String> gantiNoHp(String? id, Map<String, dynamic> body) async {
    final u = await _pemilik(id);
    final hp = normalisasiHp('${body['no_hp'] ?? ''}');
    final errors = {
      if (!_passwordCocok(u, body['password'])) 'password': 'Password saat ini salah.',
      if (hp == u['no_hp'])
        'no_hp': 'No. HP baru sama dengan No. HP sekarang.'
      else
        ...await _cekHp(hp, '${body['no_hp_confirmation'] ?? ''}'),
    };
    if (errors.isNotEmpty) _validasi(errors);
    u['no_hp'] = hp;
    return hp;
  }

  /// Hanya akun login yang dihapus; rekening tetap ada dan bisa diaktivasi lagi.
  /// Mengembalikan pesan untuk nasabah, sama seperti server.
  Future<String> hapusAkun(String? id, String password) async {
    final u = await _pemilik(id);
    if (!_passwordCocok(u, password)) _validasi({'password': 'Password saat ini salah.'});
    u
      ..['password'] = null
      ..['no_hp'] = null
      ..['kode_aktivasi'] = kodeSetelahHapus;
    _cabut((_, pemilik) => pemilik == id);
    final lanjut = server.kodeAktivasiWajib
        ? 'Untuk aktivasi lagi, minta kode aktivasi baru ke teller Bank Mini.'
        : 'Anda bisa aktivasi lagi kapan saja.';
    return 'Akun login Internet Banking Anda sudah dihapus. Rekening tabungan dan data transaksi Anda '
        'tetap tersimpan di bank. $lanjut';
  }
}
