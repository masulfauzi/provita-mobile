import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

void showForgotPinSheet(BuildContext context) => showProvitaBottomSheet<void>(
  context: context,
  title: 'Lupa PIN?',
  builder: (context) => const _InfoSheet(
    icon: Symbols.lock_reset,
    message:
        'Demi keamanan, reset PIN hanya bisa dilakukan langsung di Ruang Bank Mini SMKN 2 Semarang '
        '(Gedung Akuntansi Lt. 1).',
    steps: [
      'Datang ke kasir Bank Mini pada Senin–Jumat, 07.30–15.00 WIB.',
      'Bawa kartu pelajar / kartu pegawai dan buku tabungan.',
      'Petugas akan memverifikasi identitas dan membantu membuat PIN baru.',
    ],
  ),
);

void showActivationHelpSheet(BuildContext context) => showProvitaBottomSheet<void>(
  context: context,
  title: 'Bantuan Aktivasi Akun',
  builder: (context) => const _InfoSheet(
    icon: Symbols.person_add,
    message: 'Akun Bank Provita diaktifkan oleh petugas Bank Mini setelah rekening tabungan dibuka.',
    steps: [
      'Buka rekening di Ruang Bank Mini (siswa didampingi wali kelas bila perlu).',
      'Petugas mendaftarkan NIS/NIP dan nomor HP Anda.',
      'Buat PIN 6 digit di loket, lalu masuk ke aplikasi dengan NIS/NIP dan PIN tersebut.',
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
