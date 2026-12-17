import 'dart:async';

import 'package:bank_provita/app/app.dart';
import 'package:bank_provita/app/env.dart';
import 'package:bank_provita/core/config/env_provider.dart';
import 'package:bank_provita/core/config/feature_flags.dart';
import 'package:bank_provita/core/crash/crash_reporter.dart';
import 'package:bank_provita/core/logging/app_logger.dart';
import 'package:bank_provita/core/network/dio_client.dart';
import 'package:bank_provita/core/session/notification_badge.dart';
import 'package:bank_provita/core/session/session_controller.dart';
import 'package:bank_provita/core/storage/preferences.dart';
import 'package:bank_provita/features/notifications/presentation/providers/notifications_providers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Inisialisasi bersama semua flavor: env, locale, storage, error handler.
Future<void> bootstrap(Env env) async {
  WidgetsFlutterBinding.ensureInitialized();
  AppLogger.configure(enabled: kDebugMode && !env.isProd);
  await initLocale();
  final prefs = await SharedPreferences.getInstance();

  const crash = LogCrashReporter();
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    crash.recordError(details.exception, details.stack, fatal: true);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    crash.recordError(error, stack, fatal: true);
    return true;
  };

  AppLogger.i('Bank Provita ${env.flavor} • data: ${env.dataSource.name} • ${env.apiBaseUrl}');
  final container = ProviderContainer(
    overrides: appOverrides(env: env, prefs: prefs),
    // Matikan retry otomatis Riverpod agar ErrorState tampil apa adanya.
    retry: (retryCount, error) => null,
  );
  // Sebelum router hidup, supaya deep link saat cold start ikut terkunci.
  await container.read(sessionProvider.notifier).restore();
  runApp(UncontrolledProviderScope(container: container, child: const BankProvitaApp()));
}

Future<void> initLocale() async {
  await initializeDateFormatting('id_ID');
  Intl.defaultLocale = 'id_ID';
}

/// Override provider tingkat aplikasi (juga dipakai test).
List<Override> appOverrides({required Env env, required SharedPreferences prefs}) => [
  envProvider.overrideWithValue(env),
  sharedPreferencesProvider.overrideWithValue(prefs),
  unreadNotificationCountProvider.overrideWith(
    (ref) => ref.watch(featureFlagsProvider).notifikasi ? ref.watch(unreadNotificationTotalProvider) : 0,
  ),
  unauthorizedHandlerProvider.overrideWith(
    (ref) =>
        () => ref.read(sessionProvider.notifier).end(LogoutReason.unauthorized),
  ),
];
