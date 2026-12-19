import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raa/core/database/app_database.dart';
import 'package:raa/core/database/enums.dart';
import 'package:raa/core/errors/failure.dart';
import 'package:raa/core/errors/result.dart';
import 'package:raa/features/profile/data/profile_repository.dart';
import 'package:raa/features/profile/domain/profile.dart';

void main() {
  late AppDatabase db;
  late DriftProfileRepository repository;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    repository = DriftProfileRepository(db.profileDao);
  });

  tearDown(() async {
    await db.close();
  });

  test('save trims, persists and returns success', () async {
    final Result<void> result = await repository.save(
      name: '  Maryam  ',
      gender: Gender.female,
    );

    expect(result, isA<Success<void>>());
    final Profile? profile = await repository.get();
    expect(profile?.name, 'Maryam');
    expect(profile?.gender, Gender.female);
  });

  test('blank name returns a validation failure and writes nothing', () async {
    final Result<void> result = await repository.save(name: '   ');

    expect(result, isA<FailureResult<void>>());
    expect(result.failureOrNull, isA<ValidationFailure>());
    expect(await repository.get(), isNull);
  });
}
