import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/forms/data_pribadi_form.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/auth/domain/entities/aktivasi.dart';
import 'package:bank_provita/features/auth/presentation/providers/activation_controller.dart';
import 'package:bank_provita/features/auth/presentation/providers/login_controller.dart';
import 'package:bank_provita/features/auth/presentation/widgets/auth_help_sheets.dart';
import 'package:bank_provita/features/auth/presentation/widgets/failure_banner.dart';
import 'package:bank_provita/features/auth/presentation/widgets/kode_aktivasi_formatter.dart';
import 'package:bank_provita/features/auth/presentation/widgets/ticker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Nasabah mengaktifkan akunnya sendiri: verifikasi, lalu data & password.
class ActivationPage extends ConsumerStatefulWidget {
  const ActivationPage({super.key});

  @override
  ConsumerState<ActivationPage> createState() => _ActivationPageState();
}

class _ActivationPageState extends ConsumerState<ActivationPage> with CountdownTicker {
  final _scroll = ScrollController();
  final _identitas = TextEditingController();
  final _noRekening = TextEditingController();
  final _kode = TextEditingController();
  final _pribadi = DataPribadiController();
  final _noHp = TextEditingController();
  final _ulangiNoHp = TextEditingController();
  final _password = TextEditingController();
  final _ulangiPassword = TextEditingController();
  final Map<String, GlobalKey> _akunKeys = {
    for (final f in ['no_hp', 'no_hp_confirmation', 'password', 'password_confirmation', 'persetujuan'])
      f: GlobalKey(),
  };
  Map<String, String> _akunErrors = const {};
  bool _persetujuan = false;

  /// Identitas pemilik isian saat ini; isian dibuang bila verifikasi berikutnya
  /// memakai identitas lain.
  String? _pemilikIsian;

  @override
  void dispose() {
    for (final c in [_identitas, _noRekening, _kode, _noHp, _ulangiNoHp, _password, _ulangiPassword]) {
      c.dispose();
    }
    _pribadi.dispose();
    _scroll.dispose();
    super.dispose();
  }

  ActivationController get _controller => ref.read(activationControllerProvider.notifier);

  Future<void> _cek() async {
    FocusScope.of(context).unfocus();
    await _controller.cek(identitas: _identitas.text, noRekening: _noRekening.text, kodeAktivasi: _kode.text);
  }

  void _lanjut() {
    final pemilik = _identitas.text.trim().toUpperCase();
    if (_pemilikIsian != pemilik) {
      for (final c in _pribadi.teks.values) {
        c.clear();
      }
      _noHp.clear();
      _ulangiNoHp.clear();
      _persetujuan = false;
    }
    _pemilikIsian = pemilik;
    _password.clear();
    _ulangiPassword.clear();
    _akunErrors = const {};
    _controller.lanjut();
    _keAtas();
  }

  void _keAtas() {
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  Iterable<String> get _terlarang => [
    _identitas.text.trim(),
    _noRekening.text.trim(),
    normalisasiHp(_noHp.text),
  ];

  Map<String, String> _periksaAkun() => {
    'no_hp': ?Validators.noHp(_noHp.text),
    if (normalisasiHp(_ulangiNoHp.text) != normalisasiHp(_noHp.text))
      'no_hp_confirmation': 'Konfirmasi No. HP tidak sama.',
    'password': ?Validators.passwordBaru(_password.text, terlarang: _terlarang),
    if (_ulangiPassword.text != _password.text) 'password_confirmation': 'Konfirmasi password tidak sama.',
    if (!_persetujuan) 'persetujuan': 'Persetujuan wajib dicentang.',
  };

  /// `true` bila tidak ada error. Error data pribadi didahulukan saat menggulir.
  bool _tampilkanError(Map<String, String> akun, {required bool pribadiLolos}) {
    setState(() => _akunErrors = akun);
    if (pribadiLolos && akun.isNotEmpty) {
      final key = _akunKeys[akun.keys.first];
      if (key != null) WidgetsBinding.instance.addPostFrameCallback((_) => gulirKe(key));
    }
    return pribadiLolos && akun.isEmpty;
  }

  Future<void> _kirim(HasilCekAktivasi hasil) async {
    FocusScope.of(context).unfocus();
    final pribadiLolos = _pribadi.periksa(wajibWali: hasil.wajibWali);
    if (!_tampilkanError(_periksaAkun(), pribadiLolos: pribadiLolos)) return;

    final noHp = await _controller.kirim(
      AktivasiInput(
        data: _pribadi.data,
        noHp: normalisasiHp(_noHp.text),
        ulangiNoHp: normalisasiHp(_ulangiNoHp.text),
        password: _password.text,
        ulangiPassword: _ulangiPassword.text,
        persetujuan: _persetujuan,
      ),
    );
    if (!mounted) return;
    if (noHp != null) {
      ref
          .read(loginPrefillControllerProvider.notifier)
          .set(LoginPrefill(noHp: noHp, pesan: 'Aktivasi berhasil. Masuk dengan No. HP dan password Anda.'));
      context.go(AppRoutes.login);
      return;
    }
    final state = ref.read(activationControllerProvider);
    if (state.langkah == LangkahAktivasi.verifikasi) return _keAtas();
    final errors = state.fieldErrors;
    if (errors.isEmpty) return _keAtas();
    _tampilkanError({
      for (final f in _akunKeys.keys) f: ?errors[f],
    }, pribadiLolos: _pribadi.tampilkanError(errors));
  }

  Future<void> _mundur(ActivationState state) async {
    if (state.langkah == LangkahAktivasi.data) {
      final ya = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Batalkan aktivasi?'),
          content: const Text('Isian Anda belum tersimpan.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Lanjut mengisi')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Batalkan')),
          ],
        ),
      );
      if (!(ya ?? false) || !mounted) return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(activationControllerProvider);
    final adaBatas = state.hasil != null;
    syncTicker(
      aktif: adaBatas || state.terkunci,
      onTick: () {
        final s = ref.read(activationControllerProvider);
        if (s.hasil != null && s.sisaWaktu == Duration.zero) {
          _controller.kedaluwarsa();
          _keAtas();
        }
      },
    );

    return SecureScreen(
      child: PopScope(
        canPop: state.langkah != LangkahAktivasi.data,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _mundur(state);
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Aktivasi Akun'),
            leading: BackButton(onPressed: () => _mundur(state)),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              controller: _scroll,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  StepIndicator(
                    steps: const ['Verifikasi', 'Data & password'],
                    current: state.langkah == LangkahAktivasi.data ? 1 : 0,
                  ),
                  AppSpacing.gapLg,
                  if (state.failure != null) ...[
                    FailureBanner(
                      key: const ValueKey('activation-error'),
                      failure: state.failure!,
                      lock: state.lock,
                    ),
                    AppSpacing.gapMd,
                  ],
                  ...switch (state.langkah) {
                    LangkahAktivasi.verifikasi => _verifikasi(state),
                    LangkahAktivasi.konfirmasi => _konfirmasi(state.hasil!),
                    LangkahAktivasi.data => _data(state, state.hasil!),
                  },
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _verifikasi(ActivationState state) => [
    if (state.sudahAktivasi) ...[
      PrimaryButton(
        key: const ValueKey('activation-to-login'),
        label: 'Ke Halaman Masuk',
        onPressed: () => context.go(AppRoutes.login),
      ),
      AppSpacing.gapLg,
    ],
    const Text(
      'Aktivasi dilakukan sendiri, sekali saja. Siapkan nomor rekening yang tertera di buku tabungan '
      'dan kode aktivasi dari teller.',
      style: AppTypography.bodyMd,
    ),
    AppSpacing.gapLg,
    ProvitaTextField(
      label: 'NISN / No. Nasabah',
      controller: _identitas,
      fieldKey: const ValueKey('activation-identitas'),
      error: state.fieldErrors['identitas'],
      hint: 'Siswa: NISN. Guru, karyawan, dan lembaga: No. nasabah, mis. NSB-000123.',
      enabled: !state.loading,
      textCapitalization: TextCapitalization.characters,
    ),
    const SizedBox(height: AppSpacing.fieldGap),
    ProvitaTextField(
      label: 'Nomor Rekening',
      controller: _noRekening,
      fieldKey: const ValueKey('activation-rekening'),
      error: state.fieldErrors['no_rekening'],
      hint: 'Salah satu rekening Anda yang masih aktif.',
      enabled: !state.loading,
      keyboardType: TextInputType.number,
    ),
    const SizedBox(height: AppSpacing.fieldGap),
    ProvitaTextField(
      label: 'Kode aktivasi',
      controller: _kode,
      fieldKey: const ValueKey('activation-kode'),
      error: state.fieldErrors['kode_aktivasi'],
      hint: 'Dari teller Bank Mini. Kosongkan bila Anda belum menerima kode.',
      placeholder: 'XXXX-XXXX',
      enabled: !state.loading,
      // Papan ketik tanpa saran kata, agar kode tidak dipelajari papan ketik.
      keyboardType: TextInputType.visiblePassword,
      textCapitalization: TextCapitalization.characters,
      inputFormatters: const [KodeAktivasiFormatter()],
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _cek(),
    ),
    AppSpacing.gapLg,
    PrimaryButton(
      key: const ValueKey('activation-check'),
      label: state.terkunci ? 'Tunggu ${state.lock!.sisaDetik} detik' : 'Periksa Data',
      loading: state.loading,
      onPressed: state.terkunci ? null : _cek,
    ),
    AppSpacing.gapSm,
    TextButton(onPressed: () => showActivationHelpSheet(context), child: const Text('Bantuan aktivasi')),
  ];

  List<Widget> _konfirmasi(HasilCekAktivasi hasil) => [
    ProvitaCard(
      child: Column(
        children: [
          InitialAvatar(initials: inisial(hasil.nama), size: 56),
          AppSpacing.gapMd,
          const Text('Apakah ini Anda?', style: AppTypography.bodyMd),
          AppSpacing.gapXs,
          Text(
            hasil.nama,
            key: const ValueKey('activation-nama'),
            style: AppTypography.headlineSm,
            textAlign: TextAlign.center,
          ),
          Text(hasil.kelas ?? hasil.jenis.label, style: AppTypography.bodyMd),
        ],
      ),
    ),
    AppSpacing.gapLg,
    PrimaryButton(key: const ValueKey('activation-confirm'), label: 'Ya, Lanjutkan', onPressed: _lanjut),
    AppSpacing.gapSm,
    SecondaryButton(label: 'Bukan Saya', onPressed: _controller.ulangi),
  ];

  List<Widget> _data(ActivationState state, HasilCekAktivasi hasil) {
    final sisa = state.sisaWaktu;
    final teksSisa = '${sisa.inMinutes}:${(sisa.inSeconds % 60).toString().padLeft(2, '0')}';
    final enabled = !state.loading;
    return [
      MessageBanner(
        message: 'Selesaikan dalam $teksSisa',
        detail: 'Aktivasi untuk ${hasil.nama}.',
        tone: sisa.inMinutes < 2 ? BannerTone.warning : BannerTone.info,
        icon: Symbols.timer,
      ),
      AppSpacing.gapLg,
      DataPribadiForm(controller: _pribadi, wajibWali: hasil.wajibWali, enabled: enabled),
      AppSpacing.gapSm,
      const SectionHeader(title: 'Akun Login'),
      AppSpacing.gapMd,
      const MessageBanner(
        message: 'No. HP ini menjadi ID login Anda.',
        detail: 'Pastikan nomornya aktif dan milik Anda sendiri. Satu nomor hanya untuk satu akun.',
      ),
      AppSpacing.gapMd,
      _akun(
        'no_hp',
        (error, ubah) => ProvitaTextField.hp(
          label: 'No. HP',
          controller: _noHp,
          fieldKey: const ValueKey('field-no_hp'),
          error: error,
          enabled: enabled,
          onChanged: ubah,
        ),
      ),
      _akun(
        'no_hp_confirmation',
        (error, ubah) => ProvitaTextField.hp(
          label: 'Ulangi No. HP',
          controller: _ulangiNoHp,
          fieldKey: const ValueKey('field-no_hp_confirmation'),
          error: error,
          enabled: enabled,
          onChanged: ubah,
        ),
      ),
      _akun(
        'password',
        (error, ubah) => ProvitaTextField(
          label: 'Password',
          controller: _password,
          fieldKey: const ValueKey('field-password'),
          error: error,
          enabled: enabled,
          password: true,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: ubah,
        ),
        bawah: ListenableBuilder(
          listenable: _password,
          builder: (context, _) =>
              SyaratPassword(syarat: Validators.syaratPassword(_password.text, terlarang: _terlarang)),
        ),
      ),
      _akun(
        'password_confirmation',
        (error, ubah) => ProvitaTextField(
          label: 'Ulangi Password',
          controller: _ulangiPassword,
          fieldKey: const ValueKey('field-password_confirmation'),
          error: error,
          enabled: enabled,
          password: true,
          textInputAction: TextInputAction.done,
          onChanged: ubah,
        ),
      ),
      Column(
        key: _akunKeys['persetujuan'],
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            key: const ValueKey('field-persetujuan'),
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _persetujuan,
            onChanged: enabled
                ? (v) => setState(() {
                    _persetujuan = v ?? false;
                    _akunErrors = {..._akunErrors}..remove('persetujuan');
                  })
                : null,
            title: Text(
              'Data yang saya isi benar, dan saya setuju data ini dipakai Bank Mini untuk layanan tabungan.',
              style: AppTypography.bodyMd.copyWith(color: AppColors.ink),
            ),
          ),
          if (ref.watch(envProvider).kebijakanPrivasiUrl case final url when url.isNotEmpty)
            TextButton(
              key: const ValueKey('activation-privacy'),
              onPressed: () => bukaKebijakanPrivasi(context, url),
              child: const Text('Baca kebijakan privasi'),
            ),
          if (_akunErrors['persetujuan'] case final String error)
            Text(error, style: AppTypography.bodySm.copyWith(color: AppColors.dangerInk)),
        ],
      ),
      AppSpacing.gapLg,
      PrimaryButton(
        key: const ValueKey('activation-submit'),
        label: state.terkunci ? 'Tunggu ${state.lock!.sisaDetik} detik' : 'Aktifkan Akun',
        loading: state.loading,
        onPressed: state.terkunci ? null : () => _kirim(hasil),
      ),
      AppSpacing.gapLg,
    ];
  }

  Widget _akun(
    String field,
    Widget Function(String? error, ValueChanged<String> onChanged) isian, {
    Widget? bawah,
  }) => Padding(
    key: _akunKeys[field],
    padding: const EdgeInsets.only(bottom: AppSpacing.fieldGap),
    child: Column(
      children: [
        isian(_akunErrors[field], (_) {
          if (_akunErrors.containsKey(field)) {
            setState(() => _akunErrors = {..._akunErrors}..remove(field));
          }
        }),
        if (bawah != null) ...[AppSpacing.gapSm, bawah],
      ],
    ),
  );
}
