import 'dart:async';

import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key, this.duration = const Duration(milliseconds: 1400)});
  final Duration duration;

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, () {
      if (!mounted) return;
      final done = ref.read(onboardingDoneProvider);
      context.go(done ? AppRoutes.login : AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.brandGradient),
        child: Stack(
          children: [
            const SaldoGlow(size: 360, right: -120, top: -120),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const ProvitaLogo(size: 96, onDark: true),
                  AppSpacing.gapLg,
                  Text('Bank Provita', style: AppTypography.display.copyWith(color: AppColors.white)),
                  AppSpacing.gapXs,
                  Text(
                    'BANK MINI SMKN 2 SEMARANG',
                    style: AppTypography.labelSm.copyWith(color: AppColors.onPrimaryContainer),
                  ),
                  AppSpacing.gapMd,
                  Text(
                    'Mandiri • Cerdas • Terpercaya',
                    style: AppTypography.bodyMd.copyWith(color: AppColors.whiteMuted),
                  ),
                  AppSpacing.gapXl,
                  const SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
