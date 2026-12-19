import 'package:shared_preferences/shared_preferences.dart';

/// Keys used by [SharedPreferences]-backed settings.
abstract final class SettingsKeys {
  static const String onboardingCompleted = 'onboarding.completed';
  static const String locale = 'locale';
  static const String themeMode = 'theme.mode';
  static const String textScale = 'text.scale';
  static const String notificationsEnabled = 'notifications.enabled';

  static const Set<String> all = <String>{
    onboardingCompleted,
    locale,
    themeMode,
    textScale,
    notificationsEnabled,
  };
}

/// Minimal synchronous-read settings store.
///
/// Implemented by SharedPreferences in production and by an in-memory store
/// in tests. Reads are synchronous so the first frame can render without a
/// loading state; writes are asynchronous.
abstract interface class SettingsStore {
  String? getString(String key);
  bool? getBool(String key);
  double? getDouble(String key);

  /// Passing `null` removes the entry.
  Future<void> setString(String key, String? value);
  Future<void> setBool(String key, bool value);
  Future<void> setDouble(String key, double value);
}

/// [SettingsStore] backed by [SharedPreferencesWithCache].
class SharedPreferencesSettingsStore implements SettingsStore {
  SharedPreferencesSettingsStore(this._prefs);

  final SharedPreferencesWithCache _prefs;

  /// Opens the cached preferences instance restricted to RAA's keys.
  static Future<SharedPreferencesSettingsStore> open() async {
    final SharedPreferencesWithCache prefs =
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(
            allowList: SettingsKeys.all,
          ),
        );
    return SharedPreferencesSettingsStore(prefs);
  }

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  bool? getBool(String key) => _prefs.getBool(key);

  @override
  double? getDouble(String key) => _prefs.getDouble(key);

  @override
  Future<void> setString(String key, String? value) =>
      value == null ? _prefs.remove(key) : _prefs.setString(key, value);

  @override
  Future<void> setBool(String key, bool value) => _prefs.setBool(key, value);

  @override
  Future<void> setDouble(String key, double value) =>
      _prefs.setDouble(key, value);
}
