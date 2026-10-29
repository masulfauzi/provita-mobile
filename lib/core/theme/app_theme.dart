import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:bank_provita/core/theme/app_spacing.dart';
import 'package:bank_provita/core/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

export 'app_colors.dart';
export 'app_shadows.dart';
export 'app_spacing.dart';
export 'app_typography.dart';

abstract final class AppTheme {
  /// ColorScheme dibangun manual dari token (bukan `fromSeed`)
  /// agar warna persis sama dengan desain.
  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.deepTeal,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.lightTeal,
    onPrimaryContainer: AppColors.darkTeal,
    primaryFixed: AppColors.primaryFixed,
    primaryFixedDim: AppColors.primaryFixedDim,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    secondaryContainer: AppColors.secondaryContainer,
    onSecondaryContainer: AppColors.onSecondaryContainer,
    tertiary: AppColors.tertiary,
    onTertiary: AppColors.onTertiary,
    tertiaryContainer: AppColors.tertiaryContainer,
    onTertiaryContainer: AppColors.onTertiaryContainer,
    error: AppColors.error,
    onError: AppColors.onError,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    surface: AppColors.slate50,
    onSurface: AppColors.slate900,
    onSurfaceVariant: AppColors.slate600,
    surfaceDim: AppColors.surfaceDim,
    surfaceBright: AppColors.surfaceBright,
    surfaceContainerLowest: AppColors.white,
    surfaceContainerLow: AppColors.surfaceContainerLow,
    surfaceContainer: AppColors.slate100,
    surfaceContainerHigh: AppColors.surfaceContainerHigh,
    surfaceContainerHighest: AppColors.surfaceContainerHighest,
    outline: AppColors.outline,
    outlineVariant: AppColors.slate200,
    shadow: AppColors.slate900,
    scrim: AppColors.scrim,
    inverseSurface: AppColors.inverseSurface,
    onInverseSurface: AppColors.inverseOnSurface,
    inversePrimary: AppColors.inversePrimary,
    surfaceTint: AppColors.transparent,
  );

  static ThemeData light() => _build(lightScheme);

  /// Mode gelap: struktur disiapkan, palet belum didesain (template hanya terang).
  static ThemeData dark() => light();

  static ThemeData _build(ColorScheme scheme) {
    final textTheme = AppTypography.textTheme;
    const buttonShape = RoundedRectangleBorder(borderRadius: AppRadius.brMd);
    const buttonSize = Size(64, 48);
    final buttonText = AppTypography.labelMd.copyWith(fontSize: 15, fontWeight: FontWeight.w700);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppTypography.fontFamily,
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.slate50,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.slate50,
        foregroundColor: AppColors.slate900,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.headlineMd,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(buttonSize),
          shape: const WidgetStatePropertyAll(buttonShape),
          textStyle: WidgetStatePropertyAll(buttonText),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return AppColors.slate200;
            if (states.contains(WidgetState.pressed)) return AppColors.darkTeal;
            return AppColors.deepTeal;
          }),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.disabled) ? AppColors.slate400 : AppColors.white,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: buttonText,
          backgroundColor: AppColors.deepTeal,
          foregroundColor: AppColors.white,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonSize,
          shape: buttonShape,
          textStyle: buttonText,
          foregroundColor: AppColors.deepTeal,
          side: const BorderSide(color: AppColors.slate200),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.deepTeal,
          textStyle: AppTypography.labelMd,
          shape: buttonShape,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.slate100,
        hintStyle: AppTypography.bodyMd.copyWith(color: AppColors.slate400),
        labelStyle: AppTypography.bodyMd,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 14),
        border: const OutlineInputBorder(borderRadius: AppRadius.brMd, borderSide: BorderSide.none),
        enabledBorder: const OutlineInputBorder(borderRadius: AppRadius.brMd, borderSide: BorderSide.none),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.deepTeal, width: 1.5),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.danger),
        ),
        prefixIconColor: AppColors.slate400,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.transparent,
        modalBarrierColor: AppColors.scrim,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
        showDragHandle: false,
        clipBehavior: Clip.antiAlias,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.slate900,
        contentTextStyle: AppTypography.labelMd.copyWith(color: AppColors.white),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.brMd),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.deepTeal,
        labelStyle: AppTypography.labelMd,
        secondaryLabelStyle: AppTypography.labelMd.copyWith(color: AppColors.white),
        side: const BorderSide(color: AppColors.slate200),
        shape: const StadiumBorder(),
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.white,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.brLg,
          side: BorderSide(color: AppColors.hairline),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.slate100, thickness: 1, space: 1),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.deepTeal : AppColors.slate300,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(AppColors.transparent),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.deepTeal,
        inactiveTrackColor: AppColors.lightTeal,
        thumbColor: AppColors.deepTeal,
        overlayColor: Color(0x1F0F766E),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.deepTeal,
        unselectedLabelColor: AppColors.slate600,
        labelStyle: AppTypography.labelMd,
        unselectedLabelStyle: AppTypography.labelMd,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: AppColors.transparent,
        indicator: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.brMd,
          boxShadow: [BoxShadow(color: Color(0x140F172A), blurRadius: 4, offset: Offset(0, 1))],
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.deepTeal),
      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.deepTeal,
        titleTextStyle: AppTypography.titleSm,
        subtitleTextStyle: AppTypography.bodySm,
      ),
    );
  }
}
