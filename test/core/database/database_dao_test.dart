import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raa/core/database/app_database.dart';
import 'package:raa/core/database/daos/reading_dao.dart';
import 'package:raa/core/database/enums.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('ProfileDao', () {
    test('keeps a single profile row and updates it', () async {
      expect(await db.profileDao.getProfile(), isNull);

      await db.profileDao.saveProfile(name: 'Maryam', gender: Gender.female);
      final UserProfile? first = await db.profileDao.getProfile();
      expect(first?.name, 'Maryam');
      expect(first?.gender, Gender.female);

      await db.profileDao.saveProfile(name: 'Mariam');
      final UserProfile? second = await db.profileDao.getProfile();
      expect(second?.id, first?.id, reason: 'must update, not insert');
      expect(second?.name, 'Mariam');
      expect(second?.gender, isNull);
    });
  });

  group('LibraryDao', () {
    test('toggles favorites idempotently per content', () async {
      expect(
        await db.libraryDao.isFavorite(ContentKind.quranAyah, '2:255'),
        isFalse,
      );
      expect(
        await db.libraryDao.toggleFavorite(ContentKind.quranAyah, '2:255'),
        isTrue,
      );
      expect(
        await db.libraryDao.isFavorite(ContentKind.quranAyah, '2:255'),
        isTrue,
      );
      // A second add for the same content must not create a duplicate.
      await db.libraryDao.addFavorite(ContentKind.quranAyah, '2:255');
      expect(await db.libraryDao.watchFavorites().first, hasLength(1));

      expect(
        await db.libraryDao.toggleFavorite(ContentKind.quranAyah, '2:255'),
        isFalse,
      );
      expect(await db.libraryDao.watchFavorites().first, isEmpty);
    });

    test('bookmark upsert updates note instead of duplicating', () async {
      await db.libraryDao.upsertBookmark(
        kind: ContentKind.quranAyah,
        contentId: '1:1',
        note: 'first',
      );
      await db.libraryDao.upsertBookmark(
        kind: ContentKind.quranAyah,
        contentId: '1:1',
        note: 'second',
      );
      final Bookmark? bookmark = await db.libraryDao.getBookmark(
        ContentKind.quranAyah,
        '1:1',
      );
      expect(bookmark?.note, 'second');
      expect(await db.libraryDao.watchBookmarks().first, hasLength(1));
    });
  });

  group('ReadingDao', () {
    test('progress is upserted per content', () async {
      await db.readingDao.saveProgress(
        contentType: ContentKind.quranSurah,
        contentId: '2',
        position: 'page:10',
        fraction: 0.2,
      );
      await db.readingDao.saveProgress(
        contentType: ContentKind.quranSurah,
        contentId: '2',
        position: 'page:12',
        fraction: 0.3,
      );
      final ReadingProgressEntry? progress = await db.readingDao.getProgress(
        ContentKind.quranSurah,
        '2',
      );
      expect(progress?.position, 'page:12');
      expect(progress?.fraction, 0.3);
    });

    test('latest progress feeds continue-reading', () async {
      await db.readingDao.saveProgress(
        contentType: ContentKind.quranSurah,
        contentId: '1',
        position: 'page:1',
      );
      await Future<void>.delayed(const Duration(milliseconds: 5));
      await db.readingDao.saveProgress(
        contentType: ContentKind.quranSurah,
        contentId: '2',
        position: 'page:2',
      );
      final ReadingProgressEntry? latest = await db.readingDao
          .watchLatestProgress()
          .first;
      expect(latest?.contentId, '2');
    });

    test('history is trimmed to the configured limit', () async {
      for (int i = 0; i < ReadingDao.historyLimit + 5; i++) {
        await db.readingDao.recordOpen(ContentKind.quranAyah, '1:$i');
      }
      final List<ReadingHistoryEntry> rows = await db.readingDao
          .watchRecentHistory(limit: 1000)
          .first;
      expect(rows, hasLength(ReadingDao.historyLimit));
    });
  });

  group('DownloadsDao', () {
    test('tracks state and progress for a resource', () async {
      await db.downloadsDao.upsert(
        DownloadsCompanion.insert(
          resourceType: DownloadResourceType.quranPage,
          resourceId: 'page-1',
          state: DownloadState.queued,
        ),
      );
      await db.downloadsDao.updateState(
        resourceType: DownloadResourceType.quranPage,
        resourceId: 'page-1',
        state: DownloadState.completed,
        progress: 1,
        localPath: '/tmp/page-1.svg',
        byteSize: 2048,
      );
      final Download? entry = await db.downloadsDao.find(
        DownloadResourceType.quranPage,
        'page-1',
      );
      expect(entry?.state, DownloadState.completed);
      expect(entry?.progress, 1);
      expect(entry?.localPath, '/tmp/page-1.svg');
      expect(entry?.byteSize, 2048);
    });
  });

  group('PreferencesDao', () {
    test('round-trips key/value entries', () async {
      expect(await db.preferencesDao.read('k'), isNull);
      await db.preferencesDao.write('k', 'v1');
      await db.preferencesDao.write('k', 'v2');
      expect(await db.preferencesDao.read('k'), 'v2');
      await db.preferencesDao.remove('k');
      expect(await db.preferencesDao.read('k'), isNull);
    });
  });
}
