import 'dart:developer' as developer;

typedef DbLogger = void Function(String message);

/// Simple database logger utility
class DBLogger {
  static DbLogger? _logger;

  /// Configure custom logger
  static void configure(DbLogger logger) {
    _logger = logger;
  }

  /// Log informational messages
  static void info(String message) {
    if (_logger != null) {
      _logger!(message);
    } else {
      developer.log(message, name: 'super_dbtx');
    }
  }

  /// Log errors
  static void error(String message) {
    if (_logger != null) {
      _logger!("ERROR: $message");
    } else {
      developer.log(
        message,
        name: 'sysmo_dbtx',
        level: 1000, // error level
        error: message,
      );
    }
  }
}

// class Dummy {
//   DBLogger? log;
//   getPrint() {
//     DBLogger.configure((msg) {
// print('');
// });
//   }
// }

// class A {
//   void test() {
//     print(DBLogger._logger);
//   }
// }
