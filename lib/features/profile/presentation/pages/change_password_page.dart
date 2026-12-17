import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/validators.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:bank_provita/features/profile/presentation/widgets/form_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChangePasswordPage extends ConsumerStatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  ConsumerState<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends ConsumerState<ChangePasswordPage> {
  final _lama = TextEditingController();
  final _baru = TextEditingController();
  final _ulangi = TextEditingController();
  Map<String, String> _errors = const {};
  Failure? _failure;
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [_lama, _baru, _ulangi]) {
      c.dispose();
    }
    super.dispose();
  }

  Iterable<String> get _terlarang {
    final n = ref.read(sessionProvider)?.nasabah;
    return n == null ? const [] : [n.nis, n.noHp, ...n.nomorRekening];
  }

  Future<void> _simpan() async {
    FocusScope.of(context).unfocus();
    final errors = {
      if (_lama.text.isEmpty) 'password_lama': 'Password saat ini wajib diisi.',
      'password': ?Validators.passwordBaru(_baru.text, terlarang: _terlarang),
      if (_ulangi.text != _baru.text) 'password_confirmation': 'Konfirmasi password tidak sama.',
    };
    setState(() {
      _errors = errors;
      _failure = null;
      _loading = errors.isEmpty;
    });
    if (errors.isNotEmpty) return;
    final result = await ref
        .read(profileRepositoryProvider)
        .gantiPassword(lama: _lama.text, baru: _baru.text, ulangi: _ulangi.text);
    if (!mounted) return;
    switch (result) {
      case Success():
        selesai(context, 'Password berhasil diganti. Perangkat lain telah dikeluarkan.');
      case Err(:final failure):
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

  Widget _isian(String field, String label, TextEditingController controller) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.fieldGap),
    child: ProvitaTextField(
      label: label,
      controller: controller,
      fieldKey: ValueKey('field-$field'),
      error: _errors[field],
      enabled: !_loading,
      password: true,
      onChanged: (_) => _bersihkan(field),
    ),
  );

  @override
  Widget build(BuildContext context) => FormScaffold(
    title: 'Ganti Password',
    failure: _failure,
    children: [
      _isian('password_lama', 'Password saat ini', _lama),
      _isian('password', 'Password baru', _baru),
      ListenableBuilder(
        listenable: _baru,
        builder: (context, _) =>
            SyaratPassword(syarat: Validators.syaratPassword(_baru.text, terlarang: _terlarang)),
      ),
      AppSpacing.gapMd,
      _isian('password_confirmation', 'Ulangi password baru', _ulangi),
      const MessageBanner(message: 'Perangkat lain yang sedang masuk ke akun ini akan dikeluarkan.'),
      AppSpacing.gapLg,
      PrimaryButton(
        key: const ValueKey('form-submit'),
        label: 'Simpan Password',
        loading: _loading,
        onPressed: _simpan,
      ),
    ],
  );
}
