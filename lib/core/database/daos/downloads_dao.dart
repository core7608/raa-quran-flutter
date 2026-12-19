import 'package:drift/drift.dart';

import '../app_database.dart';
import '../enums.dart';
import '../tables/downloads.dart';

part 'downloads_dao.g.dart';

/// Download metadata for offline resources.
@DriftAccessor(tables: <Type>[Downloads])
class DownloadsDao extends DatabaseAccessor<AppDatabase>
    with _$DownloadsDaoMixin {
  DownloadsDao(super.db);

  Stream<List<Download>> watchAll() {
    return (select(downloads)..orderBy(<OrderClauseGenerator<$DownloadsTable>>[
          ($DownloadsTable t) => OrderingTerm.desc(t.updatedAt),
        ]))
        .watch();
  }

  Future<Download?> find(DownloadResourceType type, String resourceId) {
    return (select(downloads)..where(
          ($DownloadsTable t) =>
              t.resourceType.equalsValue(type) &
              t.resourceId.equals(resourceId),
        ))
        .getSingleOrNull();
  }

  Future<void> upsert(DownloadsCompanion entry) {
    return into(downloads).insertOnConflictUpdate(entry);
  }

  Future<void> updateState({
    required DownloadResourceType resourceType,
    required String resourceId,
    required DownloadState state,
    double? progress,
    String? localPath,
    int? byteSize,
    String? errorMessage,
  }) {
    return (update(downloads)..where(
          ($DownloadsTable t) =>
              t.resourceType.equalsValue(resourceType) &
              t.resourceId.equals(resourceId),
        ))
        .write(
          DownloadsCompanion(
            state: Value<DownloadState>(state),
            progress: progress == null
                ? const Value<double>.absent()
                : Value<double>(progress),
            localPath: localPath == null
                ? const Value<String?>.absent()
                : Value<String?>(localPath),
            byteSize: byteSize == null
                ? const Value<int?>.absent()
                : Value<int?>(byteSize),
            errorMessage: errorMessage == null
                ? const Value<String?>.absent()
                : Value<String?>(errorMessage),
            updatedAt: Value<DateTime>(DateTime.now()),
          ),
        );
  }

  Future<void> remove(DownloadResourceType type, String resourceId) {
    return (delete(downloads)..where(
          ($DownloadsTable t) =>
              t.resourceType.equalsValue(type) &
              t.resourceId.equals(resourceId),
        ))
        .go();
  }

  Future<void> clearAll() => delete(downloads).go();
}
