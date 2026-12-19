import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/downloads_dao.dart';
import 'daos/library_dao.dart';
import 'daos/preferences_dao.dart';
import 'daos/profile_dao.dart';
import 'daos/reading_dao.dart';
import 'enums.dart';
import 'tables/bookmarks.dart';
import 'tables/downloads.dart';
import 'tables/favorites.dart';
import 'tables/preference_entries.dart';
import 'tables/reading_history_entries.dart';
import 'tables/reading_progress_entries.dart';
import 'tables/user_profiles.dart';

part 'app_database.g.dart';

/// The single local SQLite database. Everything RAA stores about the user
/// stays here on the device.
@DriftDatabase(
  tables: <Type>[
    UserProfiles,
    PreferenceEntries,
    Favorites,
    Bookmarks,
    ReadingProgressEntries,
    ReadingHistoryEntries,
    Downloads,
  ],
  daos: <Type>[
    ProfileDao,
    PreferencesDao,
    LibraryDao,
    ReadingDao,
    DownloadsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase()
      : super(
          driftDatabase(
            name: 'raa',
            web: DriftWebOptions(
              sqlite3Wasm: Uri.parse('sqlite3.wasm'),
              driftWorker: Uri.parse('drift_worker.js'),
            ),
          ),
        );

  /// Testing/tooling constructor, e.g. with `NativeDatabase.memory()`.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
