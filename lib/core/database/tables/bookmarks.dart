import 'package:drift/drift.dart';

import '../enums.dart';

/// Saved reading positions with an optional label and personal note.
class Bookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => textEnum<ContentKind>()();
  TextColumn get contentId => text().withLength(min: 1, max: 128)();
  TextColumn get label => text().nullable()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => <Set<Column>>[
        <Column>{contentType, contentId},
      ];
}
