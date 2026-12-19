import 'package:drift/drift.dart';

import '../app_database.dart';
import '../enums.dart';
import '../tables/reading_history_entries.dart';
import '../tables/reading_progress_entries.dart';

part 'reading_dao.g.dart';

/// Reading progress and recently opened history.
@DriftAccessor(tables: <Type>[ReadingProgressEntries, ReadingHistoryEntries])
class ReadingDao extends DatabaseAccessor<AppDatabase> with _$ReadingDaoMixin {
  ReadingDao(super.db);

  /// How many history rows are kept before the oldest are trimmed.
  static const int historyLimit = 100;

  // ---------------------------------------------------------------------
  // Progress
  // ---------------------------------------------------------------------

  Future<void> saveProgress({
    required ContentKind contentType,
    required String contentId,
    required String position,
    double fraction = 0,
  }) {
    return into(readingProgressEntries).insert(
      ReadingProgressEntriesCompanion.insert(
        contentType: contentType,
        contentId: contentId,
        position: position,
        fraction: Value<double>(fraction),
        updatedAt: Value<DateTime>(DateTime.now()),
      ),
      onConflict: DoUpdate(
        ($ReadingProgressEntriesTable old) => ReadingProgressEntriesCompanion(
          position: Value<String>(position),
          fraction: Value<double>(fraction),
          updatedAt: Value<DateTime>(DateTime.now()),
        ),
        target: <Column<Object>>[
          readingProgressEntries.contentType,
          readingProgressEntries.contentId,
        ],
      ),
    );
  }

  Future<ReadingProgressEntry?> getProgress(
    ContentKind contentType,
    String contentId,
  ) {
    return (select(readingProgressEntries)
          ..where(
            ($ReadingProgressEntriesTable t) =>
                t.contentType.equalsValue(contentType) &
                t.contentId.equals(contentId),
          ))
        .getSingleOrNull();
  }

  /// The most recently updated progress row, used by "Continue reading".
  Stream<ReadingProgressEntry?> watchLatestProgress() {
    return (select(readingProgressEntries)
          ..orderBy(<OrderClauseGenerator<$ReadingProgressEntriesTable>>[
            ($ReadingProgressEntriesTable t) => OrderingTerm.desc(t.updatedAt),
            ($ReadingProgressEntriesTable t) => OrderingTerm.desc(t.id),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  Future<void> clearProgress(ContentKind contentType, String contentId) {
    return (delete(readingProgressEntries)
          ..where(
            ($ReadingProgressEntriesTable t) =>
                t.contentType.equalsValue(contentType) &
                t.contentId.equals(contentId),
          ))
        .go();
  }

  // ---------------------------------------------------------------------
  // History
  // ---------------------------------------------------------------------

  /// Records that content was opened, trimming the log to [historyLimit].
  Future<void> recordOpen(ContentKind contentType, String contentId) async {
    await into(readingHistoryEntries).insert(
      ReadingHistoryEntriesCompanion.insert(
        contentType: contentType,
        contentId: contentId,
      ),
    );
    await _trimHistory();
  }

  Future<void> _trimHistory() async {
    final List<ReadingHistoryEntry> all = await (select(readingHistoryEntries)
          ..orderBy(<OrderClauseGenerator<$ReadingHistoryEntriesTable>>[
            ($ReadingHistoryEntriesTable t) => OrderingTerm.desc(t.openedAt),
          ]))
        .get();
    if (all.length <= historyLimit) return;
    final List<int> staleIds = all
        .skip(historyLimit)
        .map((ReadingHistoryEntry e) => e.id)
        .toList();
    await (delete(readingHistoryEntries)
          ..where((ReadingHistoryEntries t) => t.id.isIn(staleIds)))
        .go();
  }

  Stream<List<ReadingHistoryEntry>> watchRecentHistory({int limit = 10}) {
    return (select(readingHistoryEntries)
          ..orderBy(<OrderClauseGenerator<$ReadingHistoryEntriesTable>>[
            ($ReadingHistoryEntriesTable t) => OrderingTerm.desc(t.openedAt),
          ])
          ..limit(limit))
        .watch();
  }

  Future<void> clearHistory() => delete(readingHistoryEntries).go();
}
