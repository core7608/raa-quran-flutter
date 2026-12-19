import 'package:drift/drift.dart';

import '../app_database.dart';
import '../enums.dart';
import '../tables/bookmarks.dart';
import '../tables/favorites.dart';

part 'library_dao.g.dart';

/// Favorites and bookmarks across every content type.
@DriftAccessor(tables: <Type>[Favorites, Bookmarks])
class LibraryDao extends DatabaseAccessor<AppDatabase> with _$LibraryDaoMixin {
  LibraryDao(super.db);

  // ---------------------------------------------------------------------
  // Favorites
  // ---------------------------------------------------------------------

  Stream<List<Favorite>> watchFavorites() {
    return (select(favorites)
          ..orderBy(<OrderClauseGenerator<$FavoritesTable>>[
            ($FavoritesTable t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch();
  }

  Future<bool> isFavorite(ContentKind kind, String contentId) async {
    final Favorite? row = await (select(favorites)
          ..where(
            ($FavoritesTable t) =>
                t.contentType.equalsValue(kind) & t.contentId.equals(contentId),
          ))
        .getSingleOrNull();
    return row != null;
  }

  Stream<bool> watchIsFavorite(ContentKind kind, String contentId) {
    return (select(favorites)
          ..where(
            ($FavoritesTable t) =>
                t.contentType.equalsValue(kind) & t.contentId.equals(contentId),
          ))
        .watchSingleOrNull()
        .map((Favorite? row) => row != null);
  }

  Future<void> addFavorite(ContentKind kind, String contentId) {
    return into(favorites).insert(
      FavoritesCompanion.insert(contentType: kind, contentId: contentId),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> removeFavorite(ContentKind kind, String contentId) {
    return (delete(favorites)
          ..where(
            ($FavoritesTable t) =>
                t.contentType.equalsValue(kind) & t.contentId.equals(contentId),
          ))
        .go();
  }

  Future<bool> toggleFavorite(ContentKind kind, String contentId) async {
    final bool exists = await isFavorite(kind, contentId);
    if (exists) {
      await removeFavorite(kind, contentId);
    } else {
      await addFavorite(kind, contentId);
    }
    return !exists;
  }

  // ---------------------------------------------------------------------
  // Bookmarks
  // ---------------------------------------------------------------------

  Stream<List<Bookmark>> watchBookmarks() {
    return (select(bookmarks)
          ..orderBy(<OrderClauseGenerator<$BookmarksTable>>[
            ($BookmarksTable t) => OrderingTerm.desc(t.createdAt),
          ]))
        .watch();
  }

  Future<Bookmark?> getBookmark(ContentKind kind, String contentId) {
    return (select(bookmarks)
          ..where(
            ($BookmarksTable t) =>
                t.contentType.equalsValue(kind) & t.contentId.equals(contentId),
          ))
        .getSingleOrNull();
  }

  Future<void> upsertBookmark({
    required ContentKind kind,
    required String contentId,
    String? label,
    String? note,
  }) {
    return into(bookmarks).insert(
      BookmarksCompanion.insert(
        contentType: kind,
        contentId: contentId,
        label: Value<String?>(label),
        note: Value<String?>(note),
      ),
      onConflict: DoUpdate(
        ($BookmarksTable old) => BookmarksCompanion(
          label: Value<String?>(label),
          note: Value<String?>(note),
        ),
        target: <Column<Object>>[
          bookmarks.contentType,
          bookmarks.contentId,
        ],
      ),
    );
  }

  Future<void> removeBookmark(ContentKind kind, String contentId) {
    return (delete(bookmarks)
          ..where(
            ($BookmarksTable t) =>
                t.contentType.equalsValue(kind) & t.contentId.equals(contentId),
          ))
        .go();
  }
}
