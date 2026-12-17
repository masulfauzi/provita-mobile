import 'package:bank_provita/core/config/feature_flags.dart';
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

  static const _pantau = OnboardingSlideData(
    icon: Symbols.savings,
    accentIcon: Symbols.visibility,
    chip: 'Saldo & Mutasi',
    title: 'Pantau Tabunganmu',
    description: 'Lihat saldo dan mutasi semua rekening Bank Mini langsung dari ponsel.',
  );
  static const _qris = OnboardingSlideData(
    icon: Symbols.qr_code_scanner,
    accentIcon: Symbols.lunch_dining,
    chip: 'Simulasi',
    title: 'Coba Simulasi QRIS',
    description: 'Simulasi pembayaran di kantin dan koperasi dengan data contoh, tanpa uang sungguhan.',
  );
  static const _koran = OnboardingSlideData(
    icon: Symbols.picture_as_pdf,
    accentIcon: Symbols.download,
    chip: 'Rekening Koran PDF',
    title: 'Unduh Rekening Koran',
    description: 'Simpan atau bagikan catatan transaksi hingga 3 bulan dalam satu file PDF.',
  );
  static const _aktivasi = OnboardingSlideData(
    icon: Symbols.person_add,
    accentIcon: Symbols.check,
    chip: 'Aktivasi Mandiri',
    title: 'Aktifkan Sendiri',
    description: 'Siapkan NISN atau No. nasabah dan nomor rekening, lalu buat password Anda sendiri.',
  );

  static List<OnboardingSlideData> slides(FeatureFlags flags) => [
    _pantau,
    if (flags.qris) _qris,
    _koran,
    _aktivasi,
  ];

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _controller = PageController();
  late final List<OnboardingSlideData> _slides = OnboardingPage.slides(ref.read(featureFlagsProvider));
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
    if (_page < _slides.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOutCubic);
    } else {
      _finish();
    }
  }

  @override
  Widget build(BuildContext context) {
    final last = _page == _slides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppSpacing.gapMd,
            const StatusBadge(
              label: 'Internet Banking Bank Mini',
              tone: BadgeTone.brand,
              icon: Symbols.verified,
            ),
            AppSpacing.gapMd,
            const ProvitaLogo(size: 64),
            AppSpacing.gapSm,
            const Text('Bank Provita', style: AppTypography.headlineMd),
            const Text('Bank Mini SMK Negeri 2 Semarang', style: AppTypography.bodySm),
            AppSpacing.gapXs,
            Text(
              'Mandiri • Cerdas • Terpercaya',
              style: AppTypography.labelSm.copyWith(color: AppColors.primary),
            ),
            AppSpacing.gapMd,
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, i) => OnboardingSlide(data: _slides[i]),
              ),
            ),
            AppSpacing.gapMd,
            PageDots(count: _slides.length, index: _page),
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
                              Text('Dilindungi Password', style: AppTypography.labelMd),
                              Text(
                                'Bisa dikunci dengan sidik jari atau Face ID',
                                style: AppTypography.bodySm,
                              ),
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
                        style: AppTypography.labelMd.copyWith(color: AppColors.muted),
                        children: [
                          TextSpan(
                            text: 'Masuk',
                            style: AppTypography.labelMd.copyWith(color: AppColors.primary),
                          ),
                        ],
                      ),
                    ),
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
