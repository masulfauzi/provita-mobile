/// Hasil parsing payload QRIS (format EMVCo Merchant-Presented Mode).
class QrisPayload {
  const QrisPayload({
    required this.raw,
    required this.isDynamic,
    required this.merchantName,
    required this.city,
    required this.tags,
    this.nmid,
    this.merchantCategoryCode,
    this.postalCode,
    this.amount,
    this.currency = '360',
    this.countryCode = 'ID',
  });

  final String raw;

  /// `01` = `12` (dinamis, biasanya berisi nominal) / `11` (statis).
  final bool isDynamic;

  /// National Merchant ID, mis. `ID102030405060`.
  final String? nmid;
  final String merchantName;
  final String city;
  final String? merchantCategoryCode;
  final String? postalCode;

  /// Nominal dalam rupiah (tag 54), bila ada.
  final int? amount;
  final String currency;
  final String countryCode;

  /// Semua tag tingkat atas, untuk keperluan debug.
  final Map<String, String> tags;
}
