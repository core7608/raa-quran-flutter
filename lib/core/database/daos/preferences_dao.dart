import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/preference_entries.dart';

part 'preferences_dao.g.dart';

/// Typed key/value preferences that live in SQLite.
@DriftAccessor(tables: <Type>[PreferenceEntries])
class PreferencesDao extends DatabaseAccessor<AppDatabase>
    with _$PreferencesDaoMixin {
  PreferencesDao(super.db);

  Future<String?> read(String key) async {
    final PreferenceEntry? row = await (select(preferenceEntries)
          ..where((PreferenceEntries t) => t.key.equals(key)))
        .getSingleOrNull();
    return row?.value;
  }

  Stream<String?> watch(String key) {
    return (select(preferenceEntries)
          ..where((PreferenceEntries t) => t.key.equals(key)))
        .watchSingleOrNull()
        .map((PreferenceEntry? row) => row?.value);
  }

  Future<void> write(String key, String value) {
    return into(preferenceEntries).insertOnConflictUpdate(
      PreferenceEntriesCompanion.insert(
        key: key,
        value: value,
        updatedAt: Value<DateTime>(DateTime.now()),
      ),
    );
  }

  Future<void> remove(String key) {
    return (delete(preferenceEntries)
          ..where((PreferenceEntries t) => t.key.equals(key)))
        .go();
  }
}
