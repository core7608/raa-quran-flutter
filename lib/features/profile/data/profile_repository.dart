import '../../../core/database/app_database.dart';
import '../../../core/database/daos/profile_dao.dart';
import '../../../core/database/enums.dart';
import '../../../core/errors/failure.dart';
import '../../../core/errors/result.dart';
import '../domain/profile.dart';

/// Reads and writes the local profile. No account, no network.
abstract interface class ProfileRepository {
  Stream<Profile?> watch();
  Future<Profile?> get();

  /// Commands return a [Result] so callers can branch on failure without
  /// catching implementation exceptions.
  Future<Result<void>> save({required String name, Gender? gender});
}

class DriftProfileRepository implements ProfileRepository {
  DriftProfileRepository(this._dao);

  final ProfileDao _dao;

  @override
  Stream<Profile?> watch() => _dao.watchProfile().map(_toDomain);

  @override
  Future<Profile?> get() async => _toDomain(await _dao.getProfile());

  @override
  Future<Result<void>> save({required String name, Gender? gender}) async {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) {
      return const FailureResult<void>(
        ValidationFailure('Profile name must not be empty'),
      );
    }
    try {
      await _dao.saveProfile(name: trimmed, gender: gender);
      return const Success<void>(null);
    } on Exception catch (error) {
      return FailureResult<void>(
        DatabaseFailure('Could not save the profile', cause: error),
      );
    }
  }

  static Profile? _toDomain(UserProfile? row) {
    if (row == null) return null;
    return Profile(name: row.name, gender: row.gender);
  }
}
