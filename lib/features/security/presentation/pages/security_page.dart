import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/security/presentation/providers/security_providers.dart';
import 'package:bank_provita/features/security/presentation/widgets/security_simulation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class SecurityPage extends ConsumerWidget {
  const SecurityPage({super.key});

  Future<void> _setBiometrik(BuildContext context, WidgetRef ref, {required bool aktif}) async {
    final messenger = ScaffoldMessenger.of(context);
    final error = await ref.read(biometricSettingProvider.notifier).set(enabled: aktif);
    messenger.showSnackBar(
      SnackBar(content: Text(error ?? (aktif ? 'Kunci biometrik aktif.' : 'Kunci biometrik dimatikan.'))),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(featureFlagsProvider);
    final biometrik = ref.watch(biometricSettingProvider);
    final noHp = ref.watch(sessionProvider.select((s) => s?.nasabah.noHp)) ?? '-';

    return SecureScreen(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Keamanan Akun'),
          // Layar yang dibuka lewat deep link tidak punya halaman sebelumnya.
          leading: BackButton(
            onPressed: () => context.canPop() ? context.pop() : context.go(AppRoutes.profile),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.xl),
          children: [
            const SectionHeader(title: 'Login'),
            AppSpacing.gapSm,
            ProvitaCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _Menu(
                    key: const ValueKey('security-password'),
                    icon: Symbols.password,
                    title: 'Ganti Password',
                    subtitle: 'Perangkat lain akan dikeluarkan',
                    onTap: () => context.push(AppRoutes.changePassword),
                  ),
                  _Menu(
                    key: const ValueKey('security-no-hp'),
                    icon: Symbols.phone_iphone,
                    title: 'Ganti No. HP',
                    subtitle: noHp,
                    onTap: () => context.push(AppRoutes.changePhone),
                  ),
                  _Menu(
                    key: const ValueKey('security-riwayat'),
                    icon: Symbols.history,
                    title: 'Riwayat Login',
                    subtitle: '10 login terakhir dari semua perangkat',
                    onTap: () => context.push(AppRoutes.loginHistory),
                  ),
                ],
              ),
            ),
            AppSpacing.section,
            const SectionHeader(title: 'Kunci Aplikasi'),
            AppSpacing.gapSm,
            ProvitaCard(
              padding: EdgeInsets.zero,
              child: SwitchListTile(
                key: const ValueKey('security-biometric'),
                secondary: const TintedIcon(icon: Symbols.fingerprint, size: 40, iconSize: 20),
                title: const Text('Kunci dengan Biometrik', style: AppTypography.labelMd),
                subtitle: const Text('Buka aplikasi dengan sidik jari atau Face ID tanpa mengetik password.'),
                value: biometrik,
                onChanged: (v) => _setBiometrik(context, ref, aktif: v),
              ),
            ),
            AppSpacing.gapMd,
            MessageBanner(
              icon: Symbols.timer,
              message: biometrik
                  ? 'Aplikasi terkunci setelah 5 menit tanpa aktivitas.'
                  : 'Anda dikeluarkan setelah 5 menit tanpa aktivitas.',
              detail: biometrik
                  ? 'Siapa pun yang sidik jari atau wajahnya terdaftar di ponsel ini bisa membukanya.'
                  : 'Aktifkan kunci biometrik agar tidak perlu mengetik password setiap kali.',
            ),
            if (flags.pin || flags.limit || flags.perangkat) const SecuritySimulation(),
          ],
        ),
      ),
    );
  }
}

class _Menu extends StatelessWidget {
  const _Menu({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: TintedIcon(icon: icon, size: 40, iconSize: 20),
    title: Text(title, style: AppTypography.labelMd),
    subtitle: Text(subtitle),
    trailing: const Icon(Symbols.chevron_right, color: AppColors.subtle),
    onTap: onTap,
  );
}
