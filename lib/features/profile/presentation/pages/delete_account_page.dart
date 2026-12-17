import 'package:bank_provita/core/result/result.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/profile/presentation/providers/profile_providers.dart';
import 'package:bank_provita/features/profile/presentation/widgets/form_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Menghapus akun login (syarat Play Store & App Store). Data bank tetap ada.
class DeleteAccountPage extends ConsumerStatefulWidget {
  const DeleteAccountPage({super.key});

  @override
  ConsumerState<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends ConsumerState<DeleteAccountPage> {
  final _password = TextEditingController();
  bool _paham = false;
  bool _loading = false;
  Failure? _failure;
  String? _errorPassword;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _hapus() async {
    FocusScope.of(context).unfocus();
    if (_password.text.isEmpty) {
      setState(() => _errorPassword = 'Password wajib diisi.');
      return;
    }
    final yakin = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus akun login?'),
        content: const Text('Anda akan keluar dan tidak bisa masuk lagi sampai melakukan aktivasi ulang.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
          TextButton(
            key: const ValueKey('delete-confirm'),
            style: TextButton.styleFrom(foregroundColor: AppColors.dangerInk),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (!(yakin ?? false) || !mounted) return;
    setState(() {
      _loading = true;
      _failure = null;
      _errorPassword = null;
    });
    final session = ref.read(sessionProvider.notifier);
    final result = await ref.read(profileRepositoryProvider).hapusAkun(password: _password.text);
    switch (result) {
      case Success(:final value):
        await session.end(LogoutReason.accountDeleted, value);
      case Err(:final failure):
        if (!mounted) return;
        setState(() {
          _loading = false;
          _failure = failure;
          _errorPassword = failure.fieldErrors['password'];
        });
    }
  }

  @override
  Widget build(BuildContext context) => FormScaffold(
    title: 'Hapus Akun Login',
    failure: _failure,
    children: [
      const _Daftar(
        judul: 'Yang dihapus',
        ikonBahaya: true,
        isi: [
          'Akun login: No. HP login, password, dan riwayat login.',
          'Akses dari semua perangkat, termasuk Internet Banking di web.',
        ],
      ),
      AppSpacing.gapMd,
      const _Daftar(
        judul: 'Yang tetap ada',
        isi: [
          'Rekening dan saldo Anda di Bank Mini.',
          'Riwayat transaksi dan data pribadi Anda, karena merupakan catatan bank.',
        ],
      ),
      AppSpacing.gapMd,
      const MessageBanner(
        message: 'Ini bukan penutupan rekening.',
        detail:
            'Untuk menutup rekening atau menarik saldo, datangi teller. '
            'Anda bisa memakai aplikasi lagi dengan aktivasi ulang; mungkin perlu kode aktivasi baru dari teller.',
      ),
      AppSpacing.gapLg,
      ProvitaTextField(
        label: 'Password saat ini',
        controller: _password,
        fieldKey: const ValueKey('field-password'),
        error: _errorPassword,
        enabled: !_loading,
        password: true,
        textInputAction: TextInputAction.done,
        onChanged: (_) {
          if (_errorPassword != null) setState(() => _errorPassword = null);
        },
      ),
      CheckboxListTile(
        key: const ValueKey('delete-paham'),
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        value: _paham,
        onChanged: _loading ? null : (v) => setState(() => _paham = v ?? false),
        title: Text(
          'Saya mengerti akun login saya akan dihapus.',
          style: AppTypography.bodyMd.copyWith(color: AppColors.ink),
        ),
      ),
      AppSpacing.gapMd,
      DangerButton(
        key: const ValueKey('form-submit'),
        label: 'Hapus Akun Login',
        loading: _loading,
        onPressed: _paham ? _hapus : null,
      ),
    ],
  );
}

class _Daftar extends StatelessWidget {
  const _Daftar({required this.judul, required this.isi, this.ikonBahaya = false});
  final String judul;
  final List<String> isi;
  final bool ikonBahaya;

  @override
  Widget build(BuildContext context) => ProvitaCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          judul,
          style: AppTypography.titleMd.copyWith(color: ikonBahaya ? AppColors.dangerInk : AppColors.ink),
        ),
        AppSpacing.gapSm,
        for (final baris in isi)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('•', style: AppTypography.bodyMd),
                AppSpacing.gapSm,
                Expanded(child: Text(baris, style: AppTypography.bodyMd)),
              ],
            ),
          ),
      ],
    ),
  );
}
