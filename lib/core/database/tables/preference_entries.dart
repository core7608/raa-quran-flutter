import 'package:drift/drift.dart';

/// Rich preferences that are not needed synchronously at startup.
///
/// Boot-critical values (locale, theme mode, onboarding flag) live in
/// SharedPreferences so the first frame can render without waiting on the
/// database; everything else can be stored here as typed key/value entries.
class PreferenceEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => <Column>{key};
}
