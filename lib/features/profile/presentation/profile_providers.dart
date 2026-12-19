import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_providers.dart';
import '../data/profile_repository.dart';
import '../domain/profile.dart';

final Provider<ProfileRepository> profileRepositoryProvider =
    Provider<ProfileRepository>(
      (Ref ref) => DriftProfileRepository(ref.watch(profileDaoProvider)),
      name: 'profileRepository',
    );

/// Live profile of the device user.
final StreamProvider<Profile?> profileProvider = StreamProvider<Profile?>(
  (Ref ref) => ref.watch(profileRepositoryProvider).watch(),
  name: 'profile',
);
