import 'package:bank_provita/core/router/app_routes.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:bank_provita/core/widgets/widgets.dart';
import 'package:bank_provita/features/onboarding/presentation/providers/onboarding_providers.dart';
import 'package:bank_provita/features/onboarding/presentation/widgets/onboarding_slide.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  static const slides = [
    OnboardingSlideData(
      icon: Symbols.savings,
      accentIcon: Symbols.auto_graph,
      chip: 'Target: Rp 20.000 / Hari',
      title: 'Nabung Jadi Lebih Mudah',
      description: 'Menabung praktis langsung dari uang saku sekolah tanpa harus antre panjang di loket kasir tata usaha.',
    ),
    OnboardingSlideData(
      icon: Symbols.qr_code_scanner,
      accentIcon: Symbols.lunch_dining,
      chip: 'Semua Kantin & Koperasi SMKN 2',
      title: 'Bayar Praktis di Kantin',
      description: 'Transaksi jajan higienis, aman, dan super kilat menggunakan QRIS Bank Provita di setiap stand kantin.',
    ),
    OnboardingSlideData(
      icon: Symbols.insights,
      accentIcon: Symbols.history_toggle_off,
      chip: 'Mutasi Real-Time 24 Jam',
      title: 'Pantau Saldo Kapan Saja',
      description: 'Cek rekening Tabungan Siswa dan Simpanan SPP berkala langsung dari genggaman ponselmu.',
    ),
  ];

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref.read(onboardingDoneProvider.notifier).complete();
    if (mounted) context.go(AppRoutes.login);
  }

  void _next() {
    if (_page < OnboardingPage.slides.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final last = _page == OnboardingPage.slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppSpacing.gapMd,
            const StatusBadge(
              label: 'Aplikasi Resmi Perbankan Sekolah',
              tone: BadgeTone.brand,
              icon: Symbols.verified,
            ),
            AppSpacing.gapMd,
            const ProvitaLogo(size: 64),
            AppSpacing.gapSm,
            const Text('Bank Provita', style: AppTypography.headlineLg),
            const Text('Bank Mini SMK Negeri 2 Semarang', style: AppTypography.bodySm),
            AppSpacing.gapXs,
            Text(
              'Mandiri • Cerdas • Terpercaya',
              style: AppTypography.labelSm.copyWith(color: AppColors.deepTeal),
            ),
            AppSpacing.gapMd,
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: OnboardingPage.slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) => OnboardingSlide(data: OnboardingPage.slides[i]),
              ),
            ),
            AppSpacing.gapMd,
            PageDots(count: OnboardingPage.slides.length, index: _page),
            AppSpacing.gapMd,
            Padding(
              padding: AppSpacing.screen,
              child: Column(
                children: [
                  const ProvitaCard(
                    padding: EdgeInsets.all(AppSpacing.gutter),
                    child: Row(
                      children: [
                        TintedIcon(icon: Symbols.verified_user, size: 36, iconSize: 20),
                        AppSpacing.gapGutter,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Keamanan Terjamin', style: AppTypography.labelMd),
                              Text('PIN 6 digit & Enkripsi data sekolah', style: AppTypography.bodySm),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppSpacing.gapMd,
                  PrimaryButton(
                    key: const ValueKey('onboarding-next'),
                    label: last ? 'Mulai Sekarang' : 'Lanjut',
                    trailingIcon: Symbols.arrow_forward,
                    onPressed: _next,
                  ),
                  TextButton(
                    onPressed: _finish,
                    child: Text.rich(
                      TextSpan(
                        text: 'Sudah Punya Akun? ',
                        style: AppTypography.labelMd.copyWith(color: AppColors.slate600),
                        children: [
                          TextSpan(
                            text: 'Masuk',
                            style: AppTypography.labelMd.copyWith(color: AppColors.deepTeal),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Symbols.shield, size: 14, color: AppColors.slate400),
                      AppSpacing.gapXs,
                      Text(
                        'Terdaftar & diawasi oleh Manajemen SMKN 2 Semarang',
                        style: AppTypography.labelSm.copyWith(
                          color: AppColors.slate400,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapSm,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
