import 'package:drift/drift.dart';

import '../enums.dart';

/// Append-only log of opened content, trimmed by the repository to the most
/// recent entries. Powers "Recently opened" surfaces.
class ReadingHistoryEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => textEnum<ContentKind>()();
  TextColumn get contentId => text().withLength(min: 1, max: 128)();
  DateTimeColumn get openedAt => dateTime().withDefault(currentDateAndTime)();
}
