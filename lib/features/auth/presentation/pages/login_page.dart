import 'dart:async';

import 'package:bank_provita/core/entities/nasabah.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/utils/formatters.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/auth/presentation/providers/login_controller.dart';
import 'package:bank_provita/features/auth/presentation/widgets/auth_help_sheets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _nomorController = TextEditingController();
  Timer? _lockTicker;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _showLogoutReason());
  }

  void _showLogoutReason() {
    final reason = ref.read(lastLogoutReasonProvider);
    final message = switch (reason) {
      LogoutReason.timeout => 'Sesi berakhir otomatis karena tidak ada aktivitas selama 5 menit.',
      LogoutReason.unauthorized => 'Sesi berakhir. Silakan masuk kembali.',
      LogoutReason.devicesRevoked => 'Perangkat ini dikeluarkan dari akun.',
      _ => null,
    };
    if (message != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      ref.read(lastLogoutReasonProvider.notifier).set(null);
    }
  }

  @override
  void dispose() {
    _nomorController.dispose();
    _lockTicker?.cancel();
    super.dispose();
  }

  void _syncLockTicker(LoginState state) {
    if (state.isLocked && _lockTicker == null) {
      _lockTicker = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) return;
        setState(() {});
        if (!ref.read(loginControllerProvider).isLocked) {
          t.cancel();
          _lockTicker = null;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginControllerProvider);
    final controller = ref.read(loginControllerProvider.notifier);
    _syncLockTicker(state);

    final remaining = 6 - state.pin.length;
    final helper = state.isLocked
        ? 'Terkunci sementara • ${state.lockRemaining.inSeconds + 1} detik'
        : state.error ?? (remaining == 6 ? 'Gunakan keypad di bawah' : 'Lengkapi $remaining digit lagi');

    return SecureScreen(
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.lg),
            child: Column(
              children: [
                const _Header(),
                AppSpacing.gapLg,
                _RoleSwitch(value: state.peran, onChanged: controller.setPeran),
                AppSpacing.gapMd,
                _AccountCard(
                  state: state,
                  nomorController: _nomorController,
                  onNomorChanged: controller.setNomor,
                  onSwitchAccount: () {
                    _nomorController.clear();
                    controller.switchAccount();
                  },
                ),
                AppSpacing.gapLg,
                const Text('Masukkan 6 Digit PIN Provita', style: AppTypography.titleSm),
                const Text('Demi keamanan transaksi tabungan dan SPP Anda', style: AppTypography.bodySm),
                AppSpacing.gapMd,
                if (state.loading)
                  const SizedBox(height: 14, child: Center(child: LinearProgressIndicator(minHeight: 3)))
                else
                  PinDots(filled: state.pin.length, error: state.error != null, errorTick: state.errorTick),
                AppSpacing.gapSm,
                Text(
                  helper,
                  key: const ValueKey('login-helper'),
                  textAlign: TextAlign.center,
                  style: AppTypography.labelSm.copyWith(
                    color: state.error != null || state.isLocked ? AppColors.danger : AppColors.slate600,
                  ),
                ),
                AppSpacing.gapMd,
                NumericKeypad(
                  enabled: !state.loading && !state.isLocked,
                  onDigit: controller.addDigit,
                  onBackspace: controller.backspace,
                  onBiometric: state.biometricReady ? controller.loginWithBiometric : null,
                ),
                if (state.biometricReady) ...[
                  AppSpacing.gapMd,
                  PrimaryButton(
                    label: 'Masuk dengan Sidik Jari / Face ID',
                    icon: Symbols.fingerprint,
                    onPressed: controller.loginWithBiometric,
                  ),
                ],
                AppSpacing.gapMd,
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    TextButton(onPressed: () => showForgotPinSheet(context), child: const Text('Lupa PIN?')),
                    const Text('•', style: AppTypography.bodySm),
                    TextButton(
                      onPressed: () => showActivationHelpSheet(context),
                      child: const Text('Bantuan Aktivasi Akun'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Symbols.lock, size: 14, color: AppColors.slate400),
                    AppSpacing.gapXs,
                    Flexible(
                      child: Text(
                        'Koneksi Terenkripsi 256-bit Bank Mini Sekolah',
                        style: AppTypography.labelSm.copyWith(color: AppColors.slate400),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ProvitaLogo(size: 64),
        AppSpacing.gapSm,
        StatusBadge(label: 'SMK NEGERI 2 SEMARANG', tone: BadgeTone.brand, icon: Symbols.verified),
        AppSpacing.gapSm,
        Text('Selamat Datang di Bank Provita', style: AppTypography.headlineMd, textAlign: TextAlign.center),
        Text(
          'Aplikasi perbankan resmi siswa & pendidik SMKN 2 Semarang',
          style: AppTypography.bodyMd,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _RoleSwitch extends StatelessWidget {
  const _RoleSwitch({required this.value, required this.onChanged});
  final Peran value;
  final ValueChanged<Peran> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(color: AppColors.surfaceContainer, borderRadius: AppRadius.brMd),
      child: Row(
        children: [
          for (final peran in Peran.values)
            Expanded(
              child: GestureDetector(
                key: ValueKey('role-${peran.name}'),
                onTap: () => onChanged(peran),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: value == peran ? AppColors.white : AppColors.transparent,
                    borderRadius: AppRadius.brBase,
                    boxShadow: value == peran ? AppShadows.level1 : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        peran == Peran.siswa ? Symbols.school : Symbols.badge,
                        size: 18,
                        color: value == peran ? AppColors.deepTeal : AppColors.slate600,
                      ),
                      AppSpacing.gapXs,
                      Text(
                        peran.label,
                        style: AppTypography.labelMd.copyWith(
                          color: value == peran ? AppColors.deepTeal : AppColors.slate600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.state,
    required this.nomorController,
    required this.onNomorChanged,
    required this.onSwitchAccount,
  });

  final LoginState state;
  final TextEditingController nomorController;
  final ValueChanged<String> onNomorChanged;
  final VoidCallback onSwitchAccount;

  @override
  Widget build(BuildContext context) {
    final saved = state.savedAccount;
    final label = state.peran == Peran.siswa ? 'Nomor Identitas Siswa (NIS/NISN)' : 'NIP / No. Rekening';
    return ProvitaCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(label.toUpperCase(), style: AppTypography.labelSm.copyWith(letterSpacing: 0.6)),
              ),
              if (saved != null)
                InkWell(
                  onTap: onSwitchAccount,
                  child: Row(
                    children: [
                      Text('Ganti Akun', style: AppTypography.labelMd.copyWith(color: AppColors.deepTeal)),
                      const Icon(Symbols.sync, size: 16, color: AppColors.deepTeal),
                    ],
                  ),
                ),
            ],
          ),
          AppSpacing.gapSm,
          if (saved == null)
            TextField(
              key: const ValueKey('login-nomor'),
              controller: nomorController,
              onChanged: onNomorChanged,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(20)],
              style: AppTypography.titleSm.copyWith(
                letterSpacing: 1,
                fontFeatures: AppTypography.numericFeatures,
              ),
              decoration: const InputDecoration(
                hintText: 'Contoh: 0075849201',
                prefixIcon: Icon(Symbols.person_pin),
              ),
            )
          else ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
              decoration: const BoxDecoration(color: AppColors.slate100, borderRadius: AppRadius.brMd),
              child: Row(
                children: [
                  const Icon(Symbols.person_pin, color: AppColors.slate400),
                  AppSpacing.gapGutter,
                  Expanded(
                    child: Text(
                      saved.nomorInduk,
                      style: AppTypography.titleSm.copyWith(fontFeatures: AppTypography.numericFeatures),
                    ),
                  ),
                  const StatusBadge(label: 'Aktif'),
                ],
              ),
            ),
            AppSpacing.gapSm,
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutter),
              decoration: const BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: AppRadius.brMd,
              ),
              child: Row(
                children: [
                  InitialAvatar(initials: inisial(saved.nama), size: 40),
                  AppSpacing.gapGutter,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(saved.nama, style: AppTypography.titleSm),
                        Text(
                          '${saved.peran == Peran.siswa ? 'Kelas ' : ''}${saved.kelas ?? '-'} • SMKN 2 Semarang',
                          style: AppTypography.bodySm,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Symbols.check_circle, color: AppColors.emerald, fill: 1),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
