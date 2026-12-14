import 'package:bank_provita/core/theme/app_colors.dart';
import 'package:bank_provita/core/theme/app_spacing.dart';
import 'package:bank_provita/core/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

export 'app_colors.dart';
export 'app_shadows.dart';
export 'app_spacing.dart';
export 'app_typography.dart';
export 'product_style.dart';

abstract final class AppTheme {
  /// ColorScheme dibangun manual dari token (bukan `fromSeed`)
  /// agar warna persis sama dengan versi web.
  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    primaryFixed: AppColors.primarySoftStrong,
    primaryFixedDim: AppColors.onPrimaryContainer,
    onPrimaryFixed: AppColors.primaryContainer,
    onPrimaryFixedVariant: AppColors.primaryHover,
    secondary: AppColors.aksen,
    onSecondary: AppColors.primaryContainer,
    secondaryContainer: AppColors.primarySoftStrong,
    onSecondaryContainer: AppColors.primaryHover,
    tertiary: AppColors.unguInk,
    onTertiary: AppColors.white,
    tertiaryContainer: AppColors.unguSoft,
    onTertiaryContainer: AppColors.unguInk,
    error: AppColors.dangerInk,
    onError: AppColors.white,
    errorContainer: AppColors.dangerSoft,
    onErrorContainer: AppColors.dangerInk,
    surface: AppColors.card,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.muted,
    surfaceDim: AppColors.hairline,
    surfaceBright: AppColors.card,
    surfaceContainerLowest: AppColors.card,
    surfaceContainerLow: AppColors.canvas,
    surfaceContainer: AppColors.canvas,
    surfaceContainerHigh: AppColors.hairline,
    surfaceContainerHighest: AppColors.outline,
    outline: AppColors.outlineStrong,
    outlineVariant: AppColors.outline,
    shadow: AppColors.shadow,
    scrim: AppColors.scrim,
    inverseSurface: AppColors.ink,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.onPrimaryContainer,
    surfaceTint: AppColors.transparent,
  );

  static ThemeData light() => _build(lightScheme);

  /// Mode gelap belum dirancang (web hanya terang); aplikasi dikunci ke terang.
  static ThemeData dark() => light();

  static ThemeData _build(ColorScheme scheme) {
    const buttonShape = RoundedRectangleBorder(borderRadius: AppRadius.brMd);
    const buttonSize = Size(64, AppSpacing.controlHeight);
    const buttonPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 10);
    const buttonText = AppTypography.titleMd;

    const inputBorder = OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide(color: AppColors.outlineStrong),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      fontFamily: AppTypography.fontFamily,
      textTheme: AppTypography.textTheme,
      scaffoldBackgroundColor: AppColors.canvas,
      canvasColor: AppColors.canvas,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.card,
        foregroundColor: AppColors.ink,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: AppSpacing.appBarHeight,
        titleTextStyle: AppTypography.titleMd,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        shape: Border(bottom: BorderSide(color: AppColors.outline)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(buttonSize),
          padding: const WidgetStatePropertyAll(buttonPadding),
          shape: const WidgetStatePropertyAll(buttonShape),
          textStyle: const WidgetStatePropertyAll(buttonText),
          elevation: const WidgetStatePropertyAll(0),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.disabled)) return AppColors.primary.withValues(alpha: .5);
            if (states.contains(WidgetState.pressed)) return AppColors.primaryHover;
            return AppColors.primary;
          }),
          foregroundColor: const WidgetStatePropertyAll(AppColors.onPrimary),
          overlayColor: WidgetStatePropertyAll(AppColors.primaryActive.withValues(alpha: .12)),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: buttonText,
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          disabledBackgroundColor: AppColors.primary.withValues(alpha: .5),
          disabledForegroundColor: AppColors.onPrimary,
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(buttonSize),
          padding: const WidgetStatePropertyAll(buttonPadding),
          shape: const WidgetStatePropertyAll(buttonShape),
          textStyle: const WidgetStatePropertyAll(buttonText),
          backgroundColor: const WidgetStatePropertyAll(AppColors.card),
          foregroundColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.disabled) ? AppColors.ink.withValues(alpha: .5) : AppColors.ink,
          ),
          side: const WidgetStatePropertyAll(BorderSide(color: AppColors.outlineStrong)),
          overlayColor: const WidgetStatePropertyAll(AppColors.hairline),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: AppTypography.labelMd,
          shape: buttonShape,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(minimumSize: const Size.square(AppSpacing.controlHeight)),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        hintStyle: TextStyle(color: AppColors.subtle),
        labelStyle: AppTypography.labelMd,
        helperStyle: AppTypography.bodySm,
        errorStyle: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 12,
          height: 16 / 12,
          color: AppColors.dangerInk,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: inputBorder,
        enabledBorder: inputBorder,
        disabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.dangerInk),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide(color: AppColors.dangerInk, width: 2),
        ),
        prefixIconColor: AppColors.subtle,
        suffixIconColor: AppColors.muted,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.aksen.withValues(alpha: .3),
        selectionHandleColor: AppColors.primary,
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.card,
        surfaceTintColor: AppColors.transparent,
        barrierColor: AppColors.scrim,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brXl),
        titleTextStyle: AppTypography.headlineSm,
        contentTextStyle: AppTypography.bodyMd,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.card,
        surfaceTintColor: AppColors.transparent,
        modalBarrierColor: AppColors.scrim,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.sheetTop),
        showDragHandle: false,
        clipBehavior: Clip.antiAlias,
      ),
      popupMenuTheme: const PopupMenuThemeData(
        color: AppColors.card,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.brMd,
          side: BorderSide(color: AppColors.outline),
        ),
        textStyle: AppTypography.bodyMd,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 14,
          height: 20 / 14,
          color: AppColors.white,
        ),
        actionTextColor: AppColors.aksen,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.card,
        selectedColor: AppColors.primarySoftStrong,
        labelStyle: AppTypography.labelMd,
        secondaryLabelStyle: TextStyle(
          fontFamily: AppTypography.fontFamily,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryHover,
        ),
        side: BorderSide(color: AppColors.outline),
        shape: StadiumBorder(),
        showCheckmark: false,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.card,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.brLg,
          side: BorderSide(color: AppColors.outline),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.card,
        surfaceTintColor: AppColors.transparent,
        indicatorColor: AppColors.primarySoftStrong,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (s) => AppTypography.labelMd.copyWith(
            color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.muted,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: 20,
            color: s.contains(WidgetState.selected) ? AppColors.primary : AppColors.muted,
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.hairline, thickness: 1, space: 1),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : AppColors.transparent,
        ),
        checkColor: const WidgetStatePropertyAll(AppColors.white),
        side: const BorderSide(color: AppColors.outlineStrong, width: 1.5),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.brSm),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : AppColors.outlineStrong,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.primary : AppColors.outlineStrong,
        ),
        trackOutlineColor: const WidgetStatePropertyAll(AppColors.transparent),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.primary,
        inactiveTrackColor: AppColors.primarySoftStrong,
        thumbColor: AppColors.primary,
        overlayColor: AppColors.primary.withValues(alpha: .12),
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.muted,
        labelStyle: AppTypography.labelMd,
        unselectedLabelStyle: AppTypography.labelMd,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: AppColors.transparent,
        indicator: BoxDecoration(
          color: AppColors.card,
          borderRadius: AppRadius.brMd,
          boxShadow: [BoxShadow(color: Color(0x0F0F172A), blurRadius: 3, offset: Offset(0, 1))],
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: AppColors.hairline,
        circularTrackColor: AppColors.hairline,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.primary,
        titleTextStyle: AppTypography.titleMd,
        subtitleTextStyle: AppTypography.bodySm,
      ),
      tooltipTheme: const TooltipThemeData(
        decoration: BoxDecoration(color: AppColors.ink, borderRadius: AppRadius.brBase),
        textStyle: TextStyle(fontFamily: AppTypography.fontFamily, fontSize: 12, color: AppColors.white),
      ),
    );
  }
}
