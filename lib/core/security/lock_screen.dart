import 'package:bank_provita/core/security/secure_screen.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

/// Layar kunci di atas seluruh aplikasi. Terbuka dengan biometrik; jalan lain
/// hanya keluar lalu masuk dengan password.
class LockScreen extends ConsumerStatefulWidget {
  const new({required this.lock, super.key});
  final KunciAplikasi lock;

  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.lock.mintaOtomatis) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _unlock();
      });
    }
  }

  Future<void> _unlock() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final error = await ref.read(sessionProvider.notifier).unlock();
    if (!mounted) return;
    setState(() {
      _loading = false;
      _error = error;
    });
  }

  @override
  Widget build(BuildContext context) {
    final nama = widget.lock.nama;
    return SecureScreen(
      child: Scaffold(
        key: const ValueKey('lock-screen'),
        body: DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.loginBackground),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const ProvitaLogo(size: 64),
                    AppSpacing.gapLg,
                    const Text('Aplikasi Terkunci', style: AppTypography.headlineMd),
                    AppSpacing.gapSm,
                    Text(
                      nama == null
                          ? 'Gunakan biometrik untuk melanjutkan.'
                          : 'Halo, $nama. Gunakan biometrik untuk melanjutkan.',
                      style: AppTypography.bodyMd,
                      textAlign: TextAlign.center,
                    ),
                    AppSpacing.gapLg,
                    if (_error != null) ...[
                      MessageBanner(
                        key: const ValueKey('lock-error'),
                        message: _error!,
                        tone: BannerTone.error,
                      ),
                      AppSpacing.gapMd,
                    ],
                    PrimaryButton(
                      key: const ValueKey('lock-unlock'),
                      label: 'Buka dengan Biometrik',
                      icon: Symbols.fingerprint,
                      loading: _loading,
                      onPressed: _unlock,
                    ),
                    AppSpacing.gapSm,
                    TextButton(
                      key: const ValueKey('lock-password'),
                      onPressed: () => ref.read(sessionProvider.notifier).end(),
                      child: const Text('Masuk dengan Password'),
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
