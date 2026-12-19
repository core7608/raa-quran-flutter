import 'package:drift/drift.dart';

import '../enums.dart';

/// Per-content reading position.
///
/// [position] is an opaque payload owned by the feature that wrote it
/// (page number, ayah id, scroll offset...), so later phases can evolve the
/// format without a schema migration. [fraction] is a 0..1 progress value
/// used by "Continue reading" surfaces.
class ReadingProgressEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get contentType => textEnum<ContentKind>()();
  TextColumn get contentId => text().withLength(min: 1, max: 128)();
  TextColumn get position => text()();
  RealColumn get fraction => real().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => <Set<Column>>[
        <Column>{contentType, contentId},
      ];
}
