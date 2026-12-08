import 'dart:developer' as developer;

abstract final class AppLogger {
  static const String _tag = 'NoticeApp';

  static void info(String message) {
    developer.log(message, name: '$_tag:INFO');
  }

  static void success(String message) {
    developer.log(message, name: '$_tag:SUCCESS');
  }

  static void warning(String message) {
    developer.log(message, name: '$_tag:WARN');
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    developer.log(
      message,
      name: '$_tag:ERROR',
      error: error,
      stackTrace: stackTrace,
    );
  }
}
