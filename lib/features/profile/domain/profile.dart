import 'package:flutter/foundation.dart';

import '../../../core/database/enums.dart';

/// Domain model for the local user profile.
@immutable
class Profile {
  const Profile({required this.name, this.gender});

  final String name;
  final Gender? gender;

  @override
  bool operator ==(Object other) =>
      other is Profile && other.name == name && other.gender == gender;

  @override
  int get hashCode => Object.hash(name, gender);
}
