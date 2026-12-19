import 'package:drift/drift.dart';

import '../enums.dart';

/// Local user profile.
///
/// RAA keeps a single profile row on the device. There is no account and no
/// cloud identity by design.
class UserProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get gender => textEnum<Gender>().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
