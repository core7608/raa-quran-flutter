import 'package:material_ui/material_ui.dart';

import 'app_settings.dart';
import 'settings_store.dart';

/// Reads and writes [AppSettings] through a [SettingsStore].
class SettingsRepository {
  SettingsRepository(this._store);

  final SettingsStore _store;

  AppSettings read() {
    return AppSettings(
      onboardingCompleted:
          _store.getBool(SettingsKeys.onboardingCompleted) ?? false,
      locale: _decodeLocale(_store.getString(SettingsKeys.locale)),
      themeMode: _decodeThemeMode(_store.getString(SettingsKeys.themeMode)),
      textScale: _store.getDouble(SettingsKeys.textScale) ?? 1.0,
      notificationsEnabled:
          _store.getBool(SettingsKeys.notificationsEnabled) ?? false,
    );
  }

  Future<void> writeOnboardingCompleted(bool value) =>
      _store.setBool(SettingsKeys.onboardingCompleted, value);

  Future<void> writeLocale(Locale? locale) =>
      _store.setString(SettingsKeys.locale, locale?.languageCode);

  Future<void> writeThemeMode(ThemeMode mode) =>
      _store.setString(SettingsKeys.themeMode, mode.name);

  Future<void> writeTextScale(double scale) =>
      _store.setDouble(SettingsKeys.textScale, scale);

  Future<void> writeNotificationsEnabled(bool value) =>
      _store.setBool(SettingsKeys.notificationsEnabled, value);

  static Locale? _decodeLocale(String? code) {
    if (code == null || code.isEmpty) return null;
    return Locale(code);
  }

  static ThemeMode _decodeThemeMode(String? name) {
    return ThemeMode.values.firstWhere(
      (ThemeMode mode) => mode.name == name,
      orElse: () => ThemeMode.light,
    );
  }
}
