import 'package:logger/logger.dart';

/// Logger aplikasi: aktif di dev/staging, senyap di prod (diatur di bootstrap).
abstract final class AppLogger {
  static Logger _logger = Logger(printer: PrettyPrinter(methodCount: 0));

  static void configure({required bool enabled}) {
    _logger = Logger(
      level: enabled ? Level.debug : Level.off,
      printer: PrettyPrinter(methodCount: 0, dateTimeFormat: DateTimeFormat.onlyTime),
    );
  }

  static void d(String message) => _logger.d(message);
  static void i(String message) => _logger.i(message);
  static void w(String message, [Object? error]) => _logger.w(message, error: error);
  static void e(String message, [Object? error, StackTrace? stack]) =>
      _logger.e(message, error: error, stackTrace: stack);
}
