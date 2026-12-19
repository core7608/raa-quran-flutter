import 'package:drift/drift.dart';

import '../app_database.dart';
import '../enums.dart';
import '../tables/user_profiles.dart';

part 'profile_dao.g.dart';

/// Data access for the single local profile row.
@DriftAccessor(tables: <Type>[UserProfiles])
class ProfileDao extends DatabaseAccessor<AppDatabase> with _$ProfileDaoMixin {
  ProfileDao(super.db);

  Future<UserProfile?> getProfile() =>
      (select(userProfiles)..limit(1)).getSingleOrNull();

  Stream<UserProfile?> watchProfile() =>
      (select(userProfiles)..limit(1)).watchSingleOrNull();

  Future<void> saveProfile({required String name, Gender? gender}) async {
    final UserProfile? existing = await getProfile();
    final DateTime now = DateTime.now();
    if (existing == null) {
      await into(userProfiles).insert(
        UserProfilesCompanion.insert(
          name: name,
          gender: Value<Gender?>(gender),
        ),
      );
    } else {
      await (update(userProfiles)
            ..where((UserProfiles t) => t.id.equals(existing.id)))
          .write(
        UserProfilesCompanion(
          name: Value<String>(name),
          gender: Value<Gender?>(gender),
          updatedAt: Value<DateTime>(now),
        ),
      );
    }
  }
}
