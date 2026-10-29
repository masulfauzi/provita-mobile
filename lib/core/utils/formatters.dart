import 'package:intl/intl.dart';

final _rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
final _angka = NumberFormat.decimalPattern('id_ID');

/// `rupiah(1250000)` → `Rp 1.250.000`. Uang selalu `int` rupiah.
String rupiah(int amount) => _rupiah.format(amount);

/// Rupiah dengan tanda: `+Rp 50.000` / `-Rp 15.000`.
String rupiahSigned(int amount, {required bool incoming}) => '${incoming ? '+' : '-'}${rupiah(amount.abs())}';

/// Angka tanpa simbol: `15000` → `15.000`.
String angka(int value) => _angka.format(value);

/// Rupiah ringkas untuk chip: 5000 → `Rp 5rb`, 1000000 → `Rp 1 jt`.
String rupiahRingkas(int amount) {
  if (amount >= 1000000 && amount % 1000000 == 0) return 'Rp ${amount ~/ 1000000} jt';
  if (amount >= 1000 && amount % 1000 == 0) return 'Rp ${amount ~/ 1000}rb';
  return rupiah(amount);
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Hari ini" / "Kemarin" / "12 Okt 2024".
String tanggalRelatif(DateTime date, {DateTime? now}) {
  final today = _day(now ?? DateTime.now());
  final diff = today.difference(_day(date)).inDays;
  if (diff == 0) return 'Hari ini';
  if (diff == 1) return 'Kemarin';
  return DateFormat('d MMM y', 'id_ID').format(date);
}

/// "12 Okt 2024".
String tanggal(DateTime date) => DateFormat('d MMM y', 'id_ID').format(date);

/// "Okt 2024".
String bulanTahun(DateTime date) => DateFormat('MMM y', 'id_ID').format(date);

/// "09:45".
String jam(DateTime date) => DateFormat('HH:mm').format(date);

/// "28 Okt 2024, 09:45:12 WIB".
String waktuLengkap(DateTime date) => '${DateFormat('d MMM y, HH:mm:ss', 'id_ID').format(date)} WIB';

/// "Hari ini, 09:45" / "24 Okt".
String waktuSingkat(DateTime date, {DateTime? now}) {
  final rel = tanggalRelatif(date, now: now);
  if (rel == 'Hari ini' || rel == 'Kemarin') return '$rel, ${jam(date)}';
  return DateFormat('d MMM', 'id_ID').format(date);
}

/// "10 mnt lalu", "3 jam lalu", "Kemarin, 07:15", "3 hari lalu", "22 Okt 2024".
String waktuLalu(DateTime date, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final diff = current.difference(date);
  if (diff.inMinutes < 1) return 'Baru saja';
  if (diff.inMinutes < 60) return '${diff.inMinutes} mnt lalu';
  final rel = tanggalRelatif(date, now: current);
  if (rel == 'Hari ini') return '${jam(date)} WIB';
  if (rel == 'Kemarin') return 'Kemarin, ${jam(date)}';
  if (diff.inDays < 7) return '${diff.inDays} hari lalu';
  return tanggal(date);
}

/// "0075849201" → "0075••••01".
String samarkanNomor(String nomor) {
  if (nomor.length <= 6) return nomor;
  return '${nomor.substring(0, 4)}••••${nomor.substring(nomor.length - 2)}';
}

/// Inisial nama: "Ahmad Faiz Pratama" → "AF".
String inisial(String nama) {
  final parts = nama.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first[0].toUpperCase();
  return (parts[0][0] + parts[1][0]).toUpperCase();
}
