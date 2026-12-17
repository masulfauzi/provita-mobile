import 'package:bank_provita/core/entities/data_pribadi.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Isi dan error formulir data pribadi. Kunci error = nama field API, sehingga
/// error validasi server langsung tampil di isian yang tepat.
class DataPribadiController extends ChangeNotifier {
  new([DataPribadi? awal]) {
    if (awal != null) isi(awal);
  }

  static const Set<String> _pilihan = {
    FieldPribadi.tanggalLahir,
    FieldPribadi.jenisKelamin,
    FieldPribadi.waliHubungan, //
  };

  final Map<String, TextEditingController> teks = {
    for (final f in FieldPribadi.semua)
      if (!_pilihan.contains(f)) f: TextEditingController(),
  };
  final Map<String, String?> _terpilih = {};
  final Map<String, GlobalKey> _keys = {for (final f in FieldPribadi.semua) f: GlobalKey()};
  Map<String, String> _errors = const {};

  String? pilihan(String field) => _terpilih[field];
  String? error(String field) => _errors[field];
  GlobalKey keyOf(String field) => _keys[field]!;

  void isi(DataPribadi data) {
    for (final f in teks.keys) {
      teks[f]!.text = data[f] ?? '';
    }
    for (final f in _pilihan) {
      _terpilih[f] = data[f];
    }
    _errors = const {};
    notifyListeners();
  }

  void pilih(String field, String? nilai) {
    _terpilih[field] = nilai;
    hapusError(field);
    notifyListeners();
  }

  void hapusError(String field) {
    if (!_errors.containsKey(field)) return;
    _errors = {..._errors}..remove(field);
    notifyListeners();
  }

  DataPribadi get data => DataPribadi.fromJson({
    for (final f in teks.keys) f: f == FieldPribadi.waliHp ? normalisasiHp(teks[f]!.text) : teks[f]!.text,
    ..._terpilih,
  });

  /// Pemeriksaan awal; server tetap memeriksa ulang. `true` bila lolos.
  bool periksa({required bool wajibWali}) {
    final d = data;
    String? pola(String field, String nama, String regex, String pesan) =>
        Validators.wajib(d[field], nama) ?? (RegExp(regex).hasMatch(d[field]!) ? null : pesan);
    final isiWali = [FieldPribadi.waliNama, FieldPribadi.waliHubungan, FieldPribadi.waliHp];
    return tampilkanError({
      FieldPribadi.tempatLahir: ?Validators.wajib(d[FieldPribadi.tempatLahir], 'Tempat lahir'),
      FieldPribadi.tanggalLahir: ?Validators.wajib(d[FieldPribadi.tanggalLahir], 'Tanggal lahir'),
      FieldPribadi.jenisKelamin: ?Validators.wajib(d[FieldPribadi.jenisKelamin], 'Jenis kelamin'),
      FieldPribadi.alamatJalan: ?Validators.wajib(d[FieldPribadi.alamatJalan], 'Alamat'),
      FieldPribadi.rt: ?pola(FieldPribadi.rt, 'RT', r'^\d{1,3}$', 'RT berisi 1–3 angka.'),
      FieldPribadi.rw: ?pola(FieldPribadi.rw, 'RW', r'^\d{1,3}$', 'RW berisi 1–3 angka.'),
      FieldPribadi.kelurahan: ?Validators.wajib(d[FieldPribadi.kelurahan], 'Kelurahan'),
      FieldPribadi.kecamatan: ?Validators.wajib(d[FieldPribadi.kecamatan], 'Kecamatan'),
      FieldPribadi.kota: ?Validators.wajib(d[FieldPribadi.kota], 'Kota/kabupaten'),
      FieldPribadi.kodePos: ?pola(FieldPribadi.kodePos, 'Kode pos', r'^\d{5}$', 'Kode pos berisi 5 angka.'),
      if (wajibWali)
        for (final f in isiWali)
          if (f != FieldPribadi.waliHp) f: ?Validators.wajib(d[f], _label[f]!),
      if (wajibWali || d[FieldPribadi.waliHp] != null)
        FieldPribadi.waliHp: ?Validators.noHp(d[FieldPribadi.waliHp], nama: _label[FieldPribadi.waliHp]!),
    });
  }

  static const Map<String, String> _label = {
    FieldPribadi.waliNama: 'Nama orang tua/wali',
    FieldPribadi.waliHubungan: 'Hubungan',
    FieldPribadi.waliHp: 'No. HP orang tua/wali',
  };

  /// Menampilkan error dan menggulir ke isian pertama yang salah. `true` bila
  /// tidak ada error untuk formulir ini.
  bool tampilkanError(Map<String, String> errors) {
    _errors = {for (final f in FieldPribadi.semua) f: ?errors[f]};
    notifyListeners();
    final pertama = _errors.keys.firstOrNull;
    if (pertama == null) return true;
    WidgetsBinding.instance.addPostFrameCallback((_) => gulirKe(_keys[pertama]!));
    return false;
  }

  @override
  void dispose() {
    for (final c in teks.values) {
      c.dispose();
    }
    super.dispose();
  }
}

/// Menggulir layar sampai widget pemilik [key] terlihat.
void gulirKe(GlobalKey key) {
  final context = key.currentContext;
  if (context == null) return;
  Scrollable.ensureVisible(context, alignment: 0.1, duration: const Duration(milliseconds: 250));
}

/// Isian data pribadi untuk aktivasi dan ubah profil.
class DataPribadiForm extends StatelessWidget {
  const new({required this.controller, required this.wajibWali, this.enabled = true, super.key});

  final DataPribadiController controller;

  /// Siswa wajib mengisi data orang tua/wali.
  final bool wajibWali;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Data Pribadi'),
          AppSpacing.gapMd,
          _teks(FieldPribadi.tempatLahir, 'Tempat lahir', maks: 100, kapital: true),
          _tanggal(context),
          _pilihan(FieldPribadi.jenisKelamin, 'Jenis kelamin', const {'L': 'Laki-laki', 'P': 'Perempuan'}),
          _teks(FieldPribadi.alamatJalan, 'Alamat (jalan dan nomor rumah)', maks: 255, kapital: true),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _angka(FieldPribadi.rt, 'RT', 3)),
              AppSpacing.gapMd,
              Expanded(child: _angka(FieldPribadi.rw, 'RW', 3)),
            ],
          ),
          _teks(FieldPribadi.kelurahan, 'Kelurahan/desa', maks: 100, kapital: true),
          _teks(FieldPribadi.kecamatan, 'Kecamatan', maks: 100, kapital: true),
          _teks(FieldPribadi.kota, 'Kota/kabupaten', maks: 100, kapital: true),
          _angka(FieldPribadi.kodePos, 'Kode pos', 5),
          _teks(FieldPribadi.email, 'Email (opsional)', maks: 255, keyboard: TextInputType.emailAddress),
          AppSpacing.gapSm,
          SectionHeader(title: wajibWali ? 'Orang Tua / Wali' : 'Orang Tua / Wali (opsional)'),
          AppSpacing.gapMd,
          _teks(FieldPribadi.waliNama, 'Nama orang tua/wali', maks: 255, kapital: true),
          _pilihan(FieldPribadi.waliHubungan, 'Hubungan', const {
            'ayah': 'Ayah',
            'ibu': 'Ibu',
            'wali': 'Wali',
          }),
          _bungkus(
            FieldPribadi.waliHp,
            ProvitaTextField.hp(
              label: 'No. HP orang tua/wali',
              fieldKey: const ValueKey('field-wali_hp'),
              controller: controller.teks[FieldPribadi.waliHp]!,
              error: controller.error(FieldPribadi.waliHp),
              enabled: enabled,
              onChanged: (_) => controller.hapusError(FieldPribadi.waliHp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bungkus(String field, Widget child) => Padding(
    key: controller.keyOf(field),
    padding: const EdgeInsets.only(bottom: AppSpacing.fieldGap),
    child: child,
  );

  Widget _teks(
    String field,
    String label, {
    required int maks,
    bool kapital = false,
    TextInputType? keyboard,
    List<TextInputFormatter> formatters = const [],
  }) => _bungkus(
    field,
    ProvitaTextField(
      label: label,
      fieldKey: ValueKey('field-$field'),
      controller: controller.teks[field]!,
      error: controller.error(field),
      enabled: enabled,
      keyboardType: keyboard,
      textCapitalization: kapital ? TextCapitalization.words : TextCapitalization.none,
      inputFormatters: [...formatters, LengthLimitingTextInputFormatter(maks)],
      onChanged: (_) => controller.hapusError(field),
    ),
  );

  Widget _angka(String field, String label, int maks) => _teks(
    field,
    label,
    maks: maks,
    keyboard: TextInputType.number,
    formatters: [FilteringTextInputFormatter.digitsOnly],
  );

  Widget _pilihan(String field, String label, Map<String, String> opsi) => _bungkus(
    field,
    LabeledField(
      label: label,
      error: controller.error(field),
      child: Wrap(
        spacing: AppSpacing.sm,
        children: [
          for (final MapEntry(key: nilai, value: teks) in opsi.entries)
            ChoiceChip(
              key: ValueKey('field-$field-$nilai'),
              label: Text(teks),
              selected: controller.pilihan(field) == nilai,
              showCheckmark: false,
              labelStyle: AppTypography.labelMd.copyWith(
                color: controller.pilihan(field) == nilai ? AppColors.primaryHover : AppColors.ink,
              ),
              onSelected: enabled ? (_) => controller.pilih(field, nilai) : null,
            ),
        ],
      ),
    ),
  );

  Widget _tanggal(BuildContext context) {
    const field = FieldPribadi.tanggalLahir;
    final nilai = DateTime.tryParse(controller.pilihan(field) ?? '');
    return _bungkus(
      field,
      LabeledField(
        label: 'Tanggal lahir',
        error: controller.error(field),
        child: SecondaryButton(
          key: const ValueKey('field-tanggal_lahir'),
          label: nilai == null ? 'Pilih tanggal' : tanggal(nilai),
          icon: Symbols.calendar_today,
          onPressed: enabled ? () => _pilihTanggal(context, nilai) : null,
        ),
      ),
    );
  }

  Future<void> _pilihTanggal(BuildContext context, DateTime? nilai) async {
    // Tanpa ini keyboard isian sebelumnya muncul lagi setelah dialog ditutup.
    FocusManager.instance.primaryFocus?.unfocus();
    final hariIni = sekarangWib();
    final kemarin = DateTime(hariIni.year, hariIni.month, hariIni.day - 1);
    final dipilih = await showDatePicker(
      context: context,
      initialDate: nilai ?? DateTime(hariIni.year - 16),
      firstDate: DateTime(1920),
      lastDate: kemarin,
      initialDatePickerMode: DatePickerMode.year,
      helpText: 'Tanggal lahir',
    );
    if (dipilih != null) controller.pilih(FieldPribadi.tanggalLahir, tanggalApi(dipilih));
  }
}
