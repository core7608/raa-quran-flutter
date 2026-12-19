import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import 'daos/downloads_dao.dart';
import 'daos/library_dao.dart';
import 'daos/preferences_dao.dart';
import 'daos/profile_dao.dart';
import 'daos/reading_dao.dart';

/// Owns the single database instance for the app's lifetime.
///
/// Tests override this provider with `AppDatabase.forTesting(...)`.
final Provider<AppDatabase> appDatabaseProvider = Provider<AppDatabase>((
  Ref ref,
) {
  final AppDatabase database = AppDatabase();
  ref.onDispose(database.close);
  return database;
}, name: 'appDatabase');

final Provider<ProfileDao> profileDaoProvider = Provider<ProfileDao>(
  (Ref ref) => ref.watch(appDatabaseProvider).profileDao,
  name: 'profileDao',
);

final Provider<PreferencesDao> preferencesDaoProvider =
    Provider<PreferencesDao>(
      (Ref ref) => ref.watch(appDatabaseProvider).preferencesDao,
      name: 'preferencesDao',
    );

final Provider<LibraryDao> libraryDaoProvider = Provider<LibraryDao>(
  (Ref ref) => ref.watch(appDatabaseProvider).libraryDao,
  name: 'libraryDao',
);

final Provider<ReadingDao> readingDaoProvider = Provider<ReadingDao>(
  (Ref ref) => ref.watch(appDatabaseProvider).readingDao,
  name: 'readingDao',
);

final Provider<DownloadsDao> downloadsDaoProvider = Provider<DownloadsDao>(
  (Ref ref) => ref.watch(appDatabaseProvider).downloadsDao,
  name: 'downloadsDao',
);
