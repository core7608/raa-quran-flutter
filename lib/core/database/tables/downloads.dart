import 'package:drift/drift.dart';

import '../enums.dart';

/// Metadata for resources cached on disk (Quran pages, audio, books...).
///
/// The actual bytes live in the app documents directory; this table only
/// tracks what was downloaded, where, and its current state.
class Downloads extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get resourceType => textEnum<DownloadResourceType>()();
  TextColumn get resourceId => text().withLength(min: 1, max: 256)();
  TextColumn get sourceUrl => text().nullable()();
  TextColumn get localPath => text().nullable()();
  IntColumn get byteSize => integer().nullable()();
  TextColumn get state => textEnum<DownloadState>()();
  RealColumn get progress => real().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => <Set<Column>>[
        <Column>{resourceType, resourceId},
      ];
}
