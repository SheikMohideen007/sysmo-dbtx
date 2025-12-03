import 'package:sqflite/sqflite.dart';
import 'package:sysmo_dbtx/src/db/db_logger.dart';

class SuperDatabase {
  final Database _db;

  SuperDatabase(this._db);

  Database get raw => _db;

  /// Check if DB is open
  bool get isOpen => _db.isOpen;

  /// Close DB safely
  Future<void> close() async {
    if (_db.isOpen) {
      await _db.close();
      DBLogger.info("Database closed successfully");
    } else {
      DBLogger.info("Database already closed");
    }
  }
}
