import 'package:bank_provita/features/qris/domain/entities/qris_payload.dart';

/// Payload QRIS tidak valid.
class QrisFormatException implements Exception {
  const QrisFormatException(this.reason);
  final String reason;

  @override
  String toString() => 'QrisFormatException: $reason';
}

/// Parser & encoder QRIS (EMVCo MPM): TLV dua digit tag + dua digit panjang.
abstract final class QrisParser {
  /// Tag Merchant Account Information yang dipakai QRIS nasional.
  static const _qrisNationalTag = '51';

  static QrisPayload parse(String input) {
    final raw = input.trim();
    if (raw.length < 20) throw const QrisFormatException('Payload terlalu pendek');

    final tags = parseTlv(raw);
    if (tags['00'] != '01') throw const QrisFormatException('Payload Format Indicator bukan 01');

    final crc = tags['63'];
    if (crc == null || crc.length != 4) throw const QrisFormatException('CRC tidak ditemukan');
    if (!raw.endsWith('6304$crc')) throw const QrisFormatException('CRC harus berada di akhir payload');
    final expected = crc16(raw.substring(0, raw.length - 4));
    if (expected != crc.toUpperCase()) {
      throw QrisFormatException('CRC tidak cocok (harus $expected)');
    }

    final initiation = tags['01'];
    if (initiation != null && initiation != '11' && initiation != '12') {
      throw const QrisFormatException('Point of Initiation tidak dikenal');
    }

    final name = tags['59'];
    final city = tags['60'];
    if (name == null || name.isEmpty) throw const QrisFormatException('Nama merchant kosong');
    if (city == null || city.isEmpty) throw const QrisFormatException('Kota merchant kosong');

    final currency = tags['53'] ?? '360';
    if (currency != '360') throw const QrisFormatException('Mata uang bukan Rupiah');

    int? amount;
    final rawAmount = tags['54'];
    if (rawAmount != null) {
      final value = double.tryParse(rawAmount);
      if (value == null || value <= 0) throw const QrisFormatException('Nominal tidak valid');
      amount = value.round();
    }

    return QrisPayload(
      raw: raw,
      isDynamic: initiation == '12',
      nmid: _findNmid(tags),
      merchantName: name,
      city: city,
      merchantCategoryCode: tags['52'],
      postalCode: tags['61'],
      amount: amount,
      currency: currency,
      countryCode: tags['58'] ?? 'ID',
      tags: tags,
    );
  }

  /// Validasi cepat tanpa melempar exception.
  static bool isValid(String input) {
    try {
      parse(input);
      return true;
    } on QrisFormatException {
      return false;
    }
  }

  static String? _findNmid(Map<String, String> tags) {
    final candidates = [_qrisNationalTag, for (var t = 26; t <= 45; t++) t.toString()];
    for (final tag in candidates) {
      final value = tags[tag];
      if (value == null) continue;
      try {
        final nmid = parseTlv(value)['02'];
        if (nmid != null && nmid.startsWith('ID')) return nmid;
      } on QrisFormatException {
        continue;
      }
    }
    return null;
  }

  /// Memecah string TLV menjadi peta tag → nilai.
  static Map<String, String> parseTlv(String data) {
    final result = <String, String>{};
    var i = 0;
    while (i < data.length) {
      if (i + 4 > data.length) throw const QrisFormatException('Struktur TLV terpotong');
      final tag = data.substring(i, i + 2);
      final length = int.tryParse(data.substring(i + 2, i + 4));
      if (length == null || !RegExp(r'^\d{2}$').hasMatch(tag)) {
        throw const QrisFormatException('Tag/panjang TLV tidak valid');
      }
      final end = i + 4 + length;
      if (end > data.length) throw const QrisFormatException('Panjang TLV melebihi data');
      result[tag] = data.substring(i + 4, end);
      i = end;
    }
    return result;
  }

  /// CRC16-CCITT (poly 0x1021, init 0xFFFF) dalam 4 digit hex kapital.
  static String crc16(String data) {
    var crc = 0xFFFF;
    for (final byte in data.codeUnits) {
      crc ^= byte << 8;
      for (var b = 0; b < 8; b++) {
        crc = (crc & 0x8000) != 0 ? (crc << 1) ^ 0x1021 : crc << 1;
        crc &= 0xFFFF;
      }
    }
    return crc.toRadixString(16).toUpperCase().padLeft(4, '0');
  }

  static String _tlv(String tag, String value) => '$tag${value.length.toString().padLeft(2, '0')}$value';

  /// Membuat payload QRIS (dipakai mock "kode bayar" manual & test).
  static String encode({
    required String merchantName,
    required String nmid,
    String city = 'SEMARANG',
    String mcc = '5812',
    String postalCode = '50241',
    int? amount,
  }) {
    final buffer = StringBuffer()
      ..write(_tlv('00', '01'))
      ..write(_tlv('01', amount == null ? '11' : '12'))
      ..write(_tlv(_qrisNationalTag, _tlv('00', 'ID.CO.QRIS.WWW') + _tlv('02', nmid) + _tlv('03', 'UMI')))
      ..write(_tlv('52', mcc))
      ..write(_tlv('53', '360'));
    if (amount != null) buffer.write(_tlv('54', '$amount'));
    buffer
      ..write(_tlv('58', 'ID'))
      ..write(_tlv('59', merchantName))
      ..write(_tlv('60', city))
      ..write(_tlv('61', postalCode))
      ..write('6304');
    final body = buffer.toString();
    return body + crc16(body);
  }
}
