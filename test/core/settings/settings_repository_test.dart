import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raa/core/settings/app_settings.dart';
import 'package:raa/core/settings/settings_repository.dart';
import 'package:raa/core/settings/settings_store.dart';

import '../../helpers/in_memory_settings_store.dart';

void main() {
  late SettingsRepository repository;

  setUp(() {
    repository = SettingsRepository(InMemorySettingsStore());
  });

  test('returns documented defaults for a fresh install', () {
    final AppSettings settings = repository.read();
    expect(settings.onboardingCompleted, isFalse);
    expect(settings.locale, isNull);
    expect(settings.themeMode, ThemeMode.light);
    expect(settings.textScale, 1.0);
    expect(settings.notificationsEnabled, isFalse);
  });

  test('round-trips every value', () async {
    await repository.writeOnboardingCompleted(true);
    await repository.writeLocale(const Locale('ar'));
    await repository.writeThemeMode(ThemeMode.dark);
    await repository.writeTextScale(1.2);
    await repository.writeNotificationsEnabled(true);

    final AppSettings settings = repository.read();
    expect(settings.onboardingCompleted, isTrue);
    expect(settings.locale, const Locale('ar'));
    expect(settings.themeMode, ThemeMode.dark);
    expect(settings.textScale, 1.2);
    expect(settings.notificationsEnabled, isTrue);
  });

  test('a null locale clears the saved language', () async {
    await repository.writeLocale(const Locale('en'));
    await repository.writeLocale(null);
    expect(repository.read().locale, isNull);
  });

  test('unknown persisted theme falls back to light', () {
    final SettingsStore store = InMemorySettingsStore();
    store.setString(SettingsKeys.themeMode, 'not-a-mode');
    expect(
      SettingsRepository(store).read().themeMode,
      ThemeMode.light,
    );
  });
}
