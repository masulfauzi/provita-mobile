import 'dart:async';
import 'dart:io';

import 'package:alchemist/alchemist.dart';
import 'package:bank_provita/core/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

/// Konfigurasi global test: locale Indonesia + golden test alchemist.
/// Golden "platform" hanya dibuat/diuji di mesin lokal; CI memakai golden "ci"
/// (teks diganti blok) agar stabil lintas OS.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await _loadAppFont();
  await initializeDateFormatting('id_ID');
  Intl.defaultLocale = 'id_ID';
  final isCi = Platform.environment.containsKey('CI') || Platform.environment.containsKey('GITHUB_ACTIONS');
  await AlchemistConfig.runWithConfig(
    config: AlchemistConfig(
      theme: AppTheme.light(),
      platformGoldensConfig: PlatformGoldensConfig(enabled: !isCi),
    ),
    run: testMain,
  );
}

/// Memuat Plus Jakarta Sans agar ukuran teks di test mendekati aslinya.
Future<void> _loadAppFont() async {
  final loader = FontLoader(AppTypography.fontFamily);
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$w.ttf'));
  }
  await loader.load();
}
