import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

void showForgotPasswordSheet(BuildContext context) => showProvitaBottomSheet<void>(
  context: context,
  title: 'Lupa Password atau No. HP Hilang?',
  builder: (context) => const _InfoSheet(
    icon: Symbols.lock_reset,
    message:
        'Demi keamanan, akun hanya bisa direset teller Bank Mini. Saldo dan rekening Anda tidak berubah.',
    steps: [
      'Datang ke teller Bank Mini dengan kartu pelajar atau kartu pegawai.',
      'Teller memeriksa identitas lalu mereset akun login Anda.',
      'Minta kode aktivasi baru bila diperlukan; kode lama tidak bisa dipakai lagi.',
      'Lakukan aktivasi ulang di aplikasi ini dengan No. HP dan password baru.',
    ],
  ),
);

void showActivationHelpSheet(BuildContext context) => showProvitaBottomSheet<void>(
  context: context,
  title: 'Bantuan Aktivasi',
  builder: (context) => const _InfoSheet(
    icon: Symbols.person_add,
    message: 'Anda mengaktifkan akun sendiri lewat aplikasi ini. Teller tidak membuat akun maupun password.',
    steps: [
      'Pastikan Anda sudah punya rekening di Bank Mini.',
      'Isi NISN (siswa) atau No. nasabah (guru, karyawan, lembaga) dan nomor rekening.',
      'Isi kode aktivasi yang Anda terima dari teller Bank Mini. Jangan berikan kode ini ke orang lain.',
      'Lengkapi data pribadi, No. HP, dan password, lalu masuk dengan No. HP itu.',
      'Data tidak cocok? Tanyakan NISN, No. nasabah, nomor rekening, atau kode aktivasi Anda ke teller.',
      'Akun pernah direset atau dihapus? Anda mungkin perlu kode aktivasi baru dari teller.',
    ],
  ),
);

class _InfoSheet extends StatelessWidget {
  const _InfoSheet({required this.icon, required this.message, required this.steps});
  final IconData icon;
  final String message;
  final List<String> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TintedIcon(icon: icon),
            AppSpacing.gapGutter,
            Expanded(child: Text(message, style: AppTypography.bodyMd)),
          ],
        ),
        AppSpacing.gapMd,
        for (final (i, step) in steps.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: AppColors.primarySoftStrong, shape: BoxShape.circle),
                  child: Text('${i + 1}', style: AppTypography.labelSm.copyWith(color: AppColors.primary)),
                ),
                AppSpacing.gapSm,
                Expanded(child: Text(step, style: AppTypography.bodyMd)),
              ],
            ),
          ),
        AppSpacing.gapMd,
        PrimaryButton(label: 'Saya Mengerti', onPressed: () => Navigator.of(context).pop()),
      ],
    );
  }
}
