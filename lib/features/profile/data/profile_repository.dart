import '../../../core/database/app_database.dart';
import '../../../core/database/daos/profile_dao.dart';
import '../../../core/database/enums.dart';
import '../domain/profile.dart';

/// Reads and writes the local profile. No account, no network.
abstract interface class ProfileRepository {
  Stream<Profile?> watch();
  Future<Profile?> get();
  Future<void> save({required String name, Gender? gender});
}

class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._dao);

  final ProfileDao _dao;

  @override
  Stream<Profile?> watch() => _dao.watchProfile().map(_toDomain);

  @override
  Future<Profile?> get() async => _toDomain(await _dao.getProfile());

  @override
  Future<void> save({required String name, Gender? gender}) =>
      _dao.saveProfile(name: name, gender: gender);

  static Profile? _toDomain(UserProfile? row) {
    if (row == null) return null;
    return Profile(name: row.name, gender: row.gender);
  }
}
