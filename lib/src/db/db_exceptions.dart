/// Exception thrown for general database errors.
class DBException implements Exception {
  final String message;
  DBException(this.message);
  @override
  String toString() => 'DBException: $message';
}

/// Exception thrown when there is an error opening the database.
class DBOpenException extends DBException {
  DBOpenException(super.message);
}

/// Exception thrown when there is an error during a database query.
class DBQueryException extends DBException {
  DBQueryException(super.message);
}

/// Exception thrown when there is an error during database backup or restore.
class DBBackupException extends DBException {
  DBBackupException(super.message);
}
