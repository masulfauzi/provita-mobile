import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/security/presentation/providers/security_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class ChangePinPage extends ConsumerWidget {
  const ChangePinPage({super.key});

  static const Map<ChangePinStep, (String, String)> _titles = {
    ChangePinStep.oldPin: ('Masukkan PIN Lama', 'Gunakan PIN 6-digit yang sedang Anda gunakan saat ini.'),
    ChangePinStep.newPin: ('Buat PIN Baru', 'PIN baru dipakai untuk masuk dan menyetujui transaksi.'),
    ChangePinStep.confirm: ('Konfirmasi PIN Baru', 'Masukkan sekali lagi PIN baru Anda.'),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(changePinControllerProvider);
    final ctrl = ref.read(changePinControllerProvider.notifier);

    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ubah PIN Transaksi'),
          leading: IconButton(icon: const Icon(Symbols.close), onPressed: () => context.pop()),
        ),
        body: SafeArea(
          child: s.step == ChangePinStep.done
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const TintedIcon(
                          icon: Symbols.check_circle,
                          size: 88,
                          iconSize: 48,
                          background: AppColors.emeraldTint,
                          foreground: AppColors.darkEmerald,
                        ),
                        AppSpacing.gapLg,
                        const Text('PIN Berhasil Diubah', style: AppTypography.headlineLg),
                        AppSpacing.gapSm,
                        const Text(
                          'Gunakan PIN baru untuk masuk dan bertransaksi berikutnya.',
                          style: AppTypography.bodyMd,
                          textAlign: TextAlign.center,
                        ),
                        AppSpacing.gapLg,
                        PrimaryButton(label: 'Kembali ke Keamanan', onPressed: () => context.pop()),
                      ],
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      StepIndicator(
                        steps: const ['PIN Lama', 'PIN Baru', 'Konfirmasi'],
                        current: s.step.index,
                      ),
                      AppSpacing.gapLg,
                      Text('Langkah ${s.step.index + 1} dari 3', style: AppTypography.labelSm),
                      AppSpacing.gapXs,
                      Text(_titles[s.step]!.$1, style: AppTypography.headlineMd),
                      Text(_titles[s.step]!.$2, style: AppTypography.bodySm, textAlign: TextAlign.center),
                      AppSpacing.gapLg,
                      if (s.loading)
                        const SizedBox(width: 120, height: 14, child: LinearProgressIndicator(minHeight: 3))
                      else
                        PinDots(filled: s.input.length, error: s.error != null, errorTick: s.errorTick),
                      AppSpacing.gapSm,
                      SizedBox(
                        height: 32,
                        child: s.error == null
                            ? null
                            : Text(
                                s.error!,
                                key: const ValueKey('change-pin-error'),
                                textAlign: TextAlign.center,
                                style: AppTypography.labelSm.copyWith(color: AppColors.danger),
                              ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.gutter),
                        decoration: const BoxDecoration(
                          color: AppColors.amberTint,
                          borderRadius: AppRadius.brMd,
                        ),
                        child: Row(
                          children: [
                            const Icon(Symbols.lightbulb, size: 18, color: AppColors.tertiary),
                            AppSpacing.gapSm,
                            Expanded(
                              child: Text(
                                'Hindari kombinasi tanggal lahir (DDMMYY) atau angka berulang (111111).',
                                style: AppTypography.bodySm.copyWith(color: AppColors.onTertiaryContainer),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppSpacing.gapMd,
                      NumericKeypad(
                        showLetters: false,
                        enabled: !s.loading,
                        onDigit: ctrl.addDigit,
                        onBackspace: ctrl.backspace,
                      ),
                      TextButton(onPressed: ctrl.restart, child: const Text('Mulai Ulang Alur')),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
