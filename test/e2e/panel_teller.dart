import 'dart:convert';
import 'dart:io';

/// Menerbitkan kode aktivasi lewat panel `provita-web` lokal, seperti teller sungguhan.
class PanelTeller {
  PanelTeller(String api, this.password) : _akar = Uri.parse(api).replace(path: '/');
  final Uri _akar;
  final String password;

  final _klien = HttpClient();
  final _cookie = <String, String>{};

  /// [nama] harus cocok dengan tepat satu nasabah di data seeder.
  Future<String> terbitkanKode(String nama, {bool ganti = false}) async {
    await _kirim('GET', 'login');
    await _kirim('POST', 'login', {'username': 'teller', 'password': password});
    final hasil = await _kirim('GET', 'nasabah/cari?q=${Uri.encodeQueryComponent(nama)}');
    final id = ((jsonDecode(hasil) as List).single as Map<String, dynamic>)['id'];
    final terbit = await _kirim('POST', 'nasabah/$id/kode-aktivasi', {'ganti': ganti});
    return (jsonDecode(terbit) as Map<String, dynamic>)['kode'] as String;
  }

  Future<String> _kirim(String metode, String path, [Map<String, Object>? isi]) async {
    final request = await _klien.openUrl(metode, _akar.resolve(path));
    request
      ..followRedirects = false
      ..headers.set('Accept', 'application/json')
      ..headers.contentType = ContentType.json
      ..cookies.addAll([for (final c in _cookie.entries) Cookie(c.key, c.value)]);
    if (_cookie['XSRF-TOKEN-PANEL'] case final String token) {
      request.headers.set('X-XSRF-TOKEN', Uri.decodeComponent(token));
    }
    if (isi != null) request.write(jsonEncode(isi));
    final response = await request.close();
    for (final c in response.cookies) {
      _cookie[c.name] = c.value;
    }
    final body = await utf8.decodeStream(response);
    if (response.statusCode >= 400) throw StateError('$metode /$path dijawab ${response.statusCode}');
    return body;
  }
}
