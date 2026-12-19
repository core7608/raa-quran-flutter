// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reading_dao.dart';

// ignore_for_file: type=lint
mixin _$ReadingDaoMixin on DatabaseAccessor<AppDatabase> {
  $ReadingProgressEntriesTable get readingProgressEntries =>
      attachedDatabase.readingProgressEntries;
  $ReadingHistoryEntriesTable get readingHistoryEntries =>
      attachedDatabase.readingHistoryEntries;
  ReadingDaoManager get managers => ReadingDaoManager(this);
}

class ReadingDaoManager {
  final _$ReadingDaoMixin _db;
  ReadingDaoManager(this._db);
  $$ReadingProgressEntriesTableTableManager get readingProgressEntries =>
      $$ReadingProgressEntriesTableTableManager(
        _db.attachedDatabase,
        _db.readingProgressEntries,
      );
  $$ReadingHistoryEntriesTableTableManager get readingHistoryEntries =>
      $$ReadingHistoryEntriesTableTableManager(
        _db.attachedDatabase,
        _db.readingHistoryEntries,
      );
}
