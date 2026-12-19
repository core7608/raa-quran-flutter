import 'package:drift/drift.dart';

import '../enums.dart';

/// Favorites across content types (ayah, surah, book, ...).
///
/// Rows are polymorphic: [contentType] + [contentId] identify the target
/// without coupling the schema to any single feature.
class Favorites extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => textEnum<ContentKind>()();
  TextColumn get contentId => text().withLength(min: 1, max: 128)();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => <Set<Column>>[
        <Column>{contentType, contentId},
      ];
}
