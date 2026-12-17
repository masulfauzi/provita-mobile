import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/secure_store.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/auth/presentation/providers/login_controller.dart';
import 'package:bank_provita/features/auth/presentation/widgets/auth_help_sheets.dart';
import 'package:bank_provita/features/auth/presentation/widgets/failure_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> with CountdownTicker {
  final _noHp = TextEditingController();
  final _password = TextEditingController();
  String? _info;

  @override
  void initState() {
    super.initState();
    final pesanServer = ref.read(pesanLogoutProvider);
    _info = switch (ref.read(lastLogoutReasonProvider)) {
      _ when pesanServer != null => pesanServer,
      LogoutReason.timeout => 'Anda dikeluarkan otomatis karena tidak ada aktivitas selama 5 menit.',
      LogoutReason.unauthorized => 'Sesi berakhir. Silakan masuk kembali.',
      LogoutReason.accountDeleted =>
        'Akun login sudah dihapus. Rekening dan saldo Anda tetap tercatat di Bank Mini.',
      LogoutReason.manual || null => null,
    };
    _isiNoHp();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(lastLogoutReasonProvider.notifier).set(null);
      ref.read(pesanLogoutProvider.notifier).set(null);
      _pakaiPrefill(ref.read(loginPrefillControllerProvider));
    });
  }

  /// No. HP akun terakhir di perangkat ini.
  Future<void> _isiNoHp() async {
    final saved = await ref.read(secureStoreProvider).readSavedAccount();
    if (mounted && saved != null && _noHp.text.isEmpty) setState(() => _noHp.text = saved.noHp);
  }

  /// No. HP yang baru didaftarkan lewat aktivasi.
  void _pakaiPrefill(LoginPrefill? prefill) {
    if (prefill == null) return;
    _noHp.text = prefill.noHp;
    _password.clear();
    setState(() => _info = prefill.pesan);
    ref.read(loginPrefillControllerProvider.notifier).set(null);
  }

  @override
  void dispose() {
    _noHp.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _info = null);
    await ref.read(loginControllerProvider.notifier).submit(noHp: _noHp.text, password: _password.text);
    if (mounted && ref.read(loginControllerProvider).failure?.sisaPercobaan != null) _password.clear();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginControllerProvider);
    final controller = ref.read(loginControllerProvider.notifier);
    ref.listen(loginPrefillControllerProvider, (_, next) => _pakaiPrefill(next));
    syncTicker(aktif: state.terkunci);

    return SecureScreen(
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.loginBackground),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lg, AppSpacing.md, AppSpacing.lg),
              child: AutofillGroup(
                child: Column(
                  children: [
                    const ProvitaLogo(size: 64),
                    AppSpacing.gapGutter,
                    const StatusBadge(
                      label: 'BANK MINI SMKN 2 SEMARANG',
                      tone: BadgeTone.brand,
                      icon: Symbols.verified,
                    ),
                    AppSpacing.gapGutter,
                    const Text(
                      'Masuk ke akun Anda',
                      style: AppTypography.headlineMd,
                      textAlign: TextAlign.center,
                    ),
                    const Text(
                      'Pantau saldo dan mutasi tabungan Anda',
                      style: AppTypography.bodyMd,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.gapLg,
                    if (state.failure != null) ...[
                      FailureBanner(
                        key: const ValueKey('login-error'),
                        failure: state.failure!,
                        lock: state.lock,
                      ),
                      AppSpacing.gapMd,
                    ] else if (_info != null) ...[
                      MessageBanner(key: const ValueKey('login-info'), message: _info!),
                      AppSpacing.gapMd,
                    ],
                    ProvitaCard(
                      child: Column(
                        children: [
                          ProvitaTextField.hp(
                            label: 'No. HP',
                            controller: _noHp,
                            fieldKey: const ValueKey('login-no-hp'),
                            error: state.fieldErrors['no_hp'],
                            enabled: !state.loading,
                            autofillHints: const [AutofillHints.username, AutofillHints.telephoneNumber],
                            onChanged: (_) => controller.hapusError(),
                          ),
                          const SizedBox(height: AppSpacing.fieldGap),
                          ProvitaTextField(
                            label: 'Password',
                            controller: _password,
                            fieldKey: const ValueKey('login-password'),
                            error: state.fieldErrors['password'],
                            enabled: !state.loading,
                            password: true,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.password],
                            onChanged: (_) => controller.hapusError(),
                            onSubmitted: (_) => _submit(),
                          ),
                          AppSpacing.gapLg,
                          PrimaryButton(
                            key: const ValueKey('login-submit'),
                            label: state.terkunci ? 'Tunggu ${state.lock!.sisaTeks}' : 'Masuk',
                            loading: state.loading,
                            onPressed: state.terkunci ? null : _submit,
                          ),
                        ],
                      ),
                    ),
                    AppSpacing.gapMd,
                    SecondaryButton(
                      key: const ValueKey('login-activate'),
                      label: 'Belum punya akun? Aktivasi',
                      icon: Symbols.person_add,
                      onPressed: () => context.push(AppRoutes.activation),
                    ),
                    TextButton(
                      key: const ValueKey('login-help'),
                      onPressed: () => showForgotPasswordSheet(context),
                      child: const Text('Lupa password atau No. HP hilang?'),
                    ),
                    AppSpacing.gapSm,
                    const SecurityTip(
                      message:
                          'Jangan berikan password kepada siapa pun, termasuk petugas Bank Provita. '
                          'Petugas tidak pernah meminta password Anda.',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
