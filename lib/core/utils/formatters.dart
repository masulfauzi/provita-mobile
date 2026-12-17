import 'package:clock/clock.dart';
import 'package:intl/intl.dart';

final _rupiah = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
final _angka = NumberFormat.decimalPattern('id_ID');

/// Tanda minus tipografis (U+2212), bukan tanda hubung.
const minus = '\u2212';

/// Saldo yang disembunyikan.
const rupiahTersembunyi = 'Rp ••••••';

/// `rupiah(1250000)` → `Rp 1.250.000`; negatif → `−Rp 50.000`.
/// Uang selalu `int` rupiah, tidak pernah `double`.
String rupiah(int amount) => amount < 0 ? '$minus${_rupiah.format(-amount)}' : _rupiah.format(amount);

/// Rupiah dengan tanda arah: `+Rp 50.000` / `−Rp 15.000` (U+2212).
String rupiahSigned(int amount, {required bool incoming}) =>
    '${incoming ? '+' : minus}${rupiah(amount.abs())}';

/// Nominal dari API (`"2563097.50"`) → **sen** (`256309750`) tanpa `double`.
/// Angka desimal ketiga dan seterusnya dibuang. Melempar [FormatException] bila tidak valid.
int keSen(Object? value) {
  final s = '$value'.trim();
  final m = RegExp(r'^(-?)(\d+)(?:\.(\d+))?$').firstMatch(s);
  if (m == null) throw FormatException('Nominal tidak valid', s);
  final sen = int.parse(m[2]!) * 100 + int.parse((m[3] ?? '').padRight(2, '0').substring(0, 2));
  return m[1] == '-' ? -sen : sen;
}

/// Nominal sen → rupiah. Sen hanya ditulis bila ada: `Rp 1.250.000`, `Rp 1.250,50`.
String rupiahSen(int sen) {
  final mutlak = sen.abs();
  final ekor = mutlak % 100 == 0 ? '' : ',${(mutlak % 100).toString().padLeft(2, '0')}';
  return '${sen < 0 ? minus : ''}${_rupiah.format(mutlak ~/ 100)}$ekor';
}

/// Nominal sen dengan tanda arah: `+Rp 50.000` / `−Rp 15.000`.
String rupiahSenSigned(int sen, {required bool incoming}) =>
    '${incoming ? '+' : minus}${rupiahSen(sen.abs())}';

/// Persen dari server → gaya Indonesia: `"3.50"` → `3,5%`.
String persen(String value) {
  final s = value.contains('.') ? value.replaceFirst(RegExp(r'\.?0+$'), '') : value;
  return '${s.replaceAll('.', ',')}%';
}

/// Waktu ISO 8601 dari server → jam dinding WIB, apa pun zona waktu perangkat.
/// Hasilnya `DateTime` tanpa zona: hanya untuk ditampilkan dan dikelompokkan.
DateTime waktuWib(String iso) => _wib(DateTime.parse(iso));

/// Sekarang menurut WIB, untuk dibandingkan dengan hasil [waktuWib].
DateTime sekarangWib() => _wib(clock.now());

DateTime _wib(DateTime waktu) {
  final w = waktu.toUtc().add(const Duration(hours: 7));
  return DateTime(w.year, w.month, w.day, w.hour, w.minute, w.second);
}

/// `YYYY-MM-DD` untuk parameter API.
String tanggalApi(DateTime date) => DateFormat('yyyy-MM-dd', 'en_US').format(date);

/// No. HP ke bentuk baku `08…` seperti di server: `+62 812-3456-7890` → `081234567890`.
String normalisasiHp(String value) {
  final digits = value.replaceAll(RegExp(r'\D'), '');
  return digits.startsWith('62') ? '0${digits.substring(2)}' : digits;
}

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
  final today = _day(now ?? sekarangWib());
  final diff = today.difference(_day(date)).inDays;
  if (diff == 0) return 'Hari ini';
  if (diff == 1) return 'Kemarin';
  return DateFormat('d MMM y', 'id_ID').format(date);
}

/// "12 Okt 2024".
String tanggal(DateTime date) => DateFormat('d MMM y', 'id_ID').format(date);

/// "Senin, 16 November 2026".
String tanggalPanjang(DateTime date) => DateFormat('EEEE, d MMMM y', 'id_ID').format(date);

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
  final current = now ?? sekarangWib();
  final diff = current.difference(date);
  if (diff.inMinutes < 1) return 'Baru saja';
  if (diff.inMinutes < 60) return '${diff.inMinutes} mnt lalu';
  final rel = tanggalRelatif(date, now: current);
  if (rel == 'Hari ini') return '${jam(date)} WIB';
  if (rel == 'Kemarin') return 'Kemarin, ${jam(date)}';
  if (diff.inDays < 7) return '${diff.inDays} hari lalu';
  return tanggal(date);
}

/// "1101025041" → "110 102 5041" (3-3-sisa).
String formatRekening(String nomor) {
  final s = nomor.replaceAll(RegExp(r'\s'), '');
  final m = RegExp(r'^(\d{3})(\d{3})(\d+)$').firstMatch(s);
  return m == null ? s : '${m[1]} ${m[2]} ${m[3]}';
}

/// "1101025041" → "•••041".
String samarkanRekening(String nomor, [int tampil = 3]) {
  if (nomor.isEmpty) return '';
  final n = tampil.clamp(0, nomor.length);
  return '•••${nomor.substring(nomor.length - n)}';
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

/// Panjang kode aktivasi dari teller, tanpa tanda hubung.
const panjangKode = 8;

/// Kode aktivasi tanpa spasi dan tanda hubung, huruf besar: `abcd 2345` → `ABCD2345`.
String normalisasiKode(String kode) => kode.toUpperCase().replaceAll(RegExp('[^A-Z0-9]'), '');

/// `ABCD2345` → `ABCD-2345`.
String tampilanKode(String kode) {
  const tengah = panjangKode ~/ 2;
  return kode.length > tengah ? '${kode.substring(0, tengah)}-${kode.substring(tengah)}' : kode;
}
