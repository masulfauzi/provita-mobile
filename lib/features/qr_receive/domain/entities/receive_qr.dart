/// Isi QR "Terima Transfer" antar-nasabah Bank Provita.
/// Format internal (bukan QRIS): `bankprovita://transfer?rek=...&nama=...`.
class ReceiveQr {
  const ReceiveQr({required this.nomorRekening, required this.nama, this.nominal, this.catatan = ''});

  final String nomorRekening;
  final String nama;

  /// `null` = nominal fleksibel (pembayar menentukan).
  final int? nominal;
  final String catatan;

  String toPayload() => Uri(
    scheme: 'bankprovita',
    host: 'transfer',
    queryParameters: {
      'rek': nomorRekening,
      'nama': nama,
      if (nominal != null) 'nominal': '$nominal',
      if (catatan.isNotEmpty) 'catatan': catatan,
    },
  ).toString();

  static ReceiveQr? tryParse(String raw) {
    final uri = Uri.tryParse(raw);
    if (uri == null || uri.scheme != 'bankprovita' || uri.host != 'transfer') return null;
    final rek = uri.queryParameters['rek'];
    final nama = uri.queryParameters['nama'];
    if (rek == null || nama == null) return null;
    return ReceiveQr(
      nomorRekening: rek,
      nama: nama,
      nominal: int.tryParse(uri.queryParameters['nominal'] ?? ''),
      catatan: uri.queryParameters['catatan'] ?? '',
    );
  }
}
