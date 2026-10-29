import 'package:bank_provita/core/logging/app_logger.dart';

/// Tempat crash reporting (Firebase Crashlytics / Sentry) dipasang saat produksi.
abstract interface class CrashReporter {
  Future<void> recordError(Object error, StackTrace? stack, {bool fatal = false});
}

/// Implementasi sementara: hanya menulis ke log.
class LogCrashReporter implements CrashReporter {
  const new();

  @override
  Future<void> recordError(Object error, StackTrace? stack, {bool fatal = false}) async {
    AppLogger.e(fatal ? 'FATAL' : 'Error', error, stack);
  }
}
