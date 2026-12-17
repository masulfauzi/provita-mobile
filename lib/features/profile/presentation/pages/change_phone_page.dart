import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:bank_provita/features/profile/presentation/widgets/form_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePhonePage extends ConsumerStatefulWidget {
  const ChangePhonePage({super.key});

  @override
  ConsumerState<ChangePhonePage> createState() => _ChangePhonePageState();
}

class _ChangePhonePageState extends ConsumerState<ChangePhonePage> {
  final _password = TextEditingController();
  final _noHp = TextEditingController();
  final _ulangi = TextEditingController();
  Map<String, String> _errors = const {};
  Failure? _failure;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [_password, _noHp, _ulangi]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
    FocusScope.of(context).unfocus();
    final errors = {
      'no_hp': ?Validators.noHp(_noHp.text),
      if (normalisasiHp(_ulangi.text) != normalisasiHp(_noHp.text))
        'no_hp_confirmation': 'Konfirmasi No. HP tidak sama.',
      if (_password.text.isEmpty) 'password': 'Password saat ini wajib diisi.',
    };
    setState(() {
      _errors = errors;
      _failure = null;
      _loading = errors.isEmpty;
    });
    if (errors.isNotEmpty) return;
    final result = await ref
        .read(profileRepositoryProvider)
        .gantiNoHp(
          password: _password.text,
          noHp: normalisasiHp(_noHp.text),
          ulangi: normalisasiHp(_ulangi.text),
        );
    switch (result) {
      case Success(:final value):
        final session = ref.read(sessionProvider);
        if (session != null) {
          await ref.read(sessionProvider.notifier).updateNasabah(session.nasabah.copyWith(noHp: value));
        }
        ref.invalidate(profilNasabahProvider);
        if (mounted) selesai(context, 'No. HP berhasil diganti. Pakai nomor baru saat masuk berikutnya.');
      case Err(:final failure):
        if (!mounted) return;
        setState(() {
          _loading = false;
          _failure = failure;
          _errors = failure.fieldErrors;
        });
    }
  }

  void _bersihkan(String field) {
    if (_errors.containsKey(field)) setState(() => _errors = {..._errors}..remove(field));
  }

  @override
  Widget build(BuildContext context) {
    final sekarang = ref.watch(sessionProvider.select((s) => s?.nasabah.noHp)) ?? '-';
    return FormScaffold(
      title: 'Ganti No. HP',
      failure: _failure,
      children: [
        MessageBanner(
          message: 'No. HP sekarang: $sekarang',
          detail: 'No. HP adalah ID login Anda. Pastikan nomor baru aktif dan milik Anda sendiri.',
        ),
        AppSpacing.gapLg,
        ProvitaTextField.hp(
          label: 'No. HP baru',
          controller: _noHp,
          fieldKey: const ValueKey('field-no_hp'),
          error: _errors['no_hp'],
          enabled: !_loading,
          onChanged: (_) => _bersihkan('no_hp'),
        ),
        const SizedBox(height: AppSpacing.fieldGap),
        ProvitaTextField.hp(
          label: 'Ulangi No. HP baru',
          controller: _ulangi,
          fieldKey: const ValueKey('field-no_hp_confirmation'),
          error: _errors['no_hp_confirmation'],
          enabled: !_loading,
          onChanged: (_) => _bersihkan('no_hp_confirmation'),
        ),
        const SizedBox(height: AppSpacing.fieldGap),
        ProvitaTextField(
          label: 'Password saat ini',
          controller: _password,
          fieldKey: const ValueKey('field-password'),
          error: _errors['password'],
          enabled: !_loading,
          password: true,
          textInputAction: TextInputAction.done,
          onChanged: (_) => _bersihkan('password'),
        ),
        AppSpacing.gapLg,
        PrimaryButton(
          key: const ValueKey('form-submit'),
          label: 'Simpan No. HP',
          loading: _loading,
          onPressed: _simpan,
        ),
      ],
    );
  }
}
