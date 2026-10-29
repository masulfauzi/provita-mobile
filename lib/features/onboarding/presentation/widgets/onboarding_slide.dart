import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class OnboardingSlideData {
  const OnboardingSlideData({
    required this.icon,
    required this.accentIcon,
    required this.chip,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final IconData accentIcon;
  final String chip;
  final String title;
  final String description;
}

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({required this.data, super.key});
  final OnboardingSlideData data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.screen,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.brXl,
          boxShadow: AppShadows.level1,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppColors.saldoGradient,
                    borderRadius: AppRadius.brLg,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 72,
                            height: 72,
                            decoration: const BoxDecoration(
                              color: AppColors.whiteGlass,
                              borderRadius: AppRadius.brLg,
                            ),
                            child: Icon(data.icon, size: 40, color: AppColors.white),
                          ),
                          Positioned(
                            left: -14,
                            bottom: -10,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: const BoxDecoration(
                                color: AppColors.secondaryFixedDim,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(data.accentIcon, size: 18, color: AppColors.darkTeal),
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.gapLg,
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.gutter, vertical: 6),
                        decoration: const BoxDecoration(
                          color: AppColors.whiteGlass,
                          borderRadius: AppRadius.brFull,
                        ),
                        child: Text(data.chip, style: AppTypography.labelSm.copyWith(color: AppColors.white)),
                      ),
                    ],
                  ),
                ),
              ),
              AppSpacing.gapLg,
              Text(data.title, style: AppTypography.headlineLg, textAlign: TextAlign.center),
              AppSpacing.gapSm,
              Text(
                data.description,
                style: AppTypography.bodyMd.copyWith(fontSize: 15, height: 1.5),
                textAlign: TextAlign.center,
              ),
              AppSpacing.gapSm,
            ],
          ),
        ),
      ),
    );
  }
}
