import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app_settings.dart';
import 'settings_repository.dart';

/// Overridden at bootstrap with a repository built from SharedPreferences,
/// and in tests with an in-memory store.
final Provider<SettingsRepository> settingsRepositoryProvider =
    Provider<SettingsRepository>(
      (Ref ref) => throw UnimplementedError(
        'settingsRepositoryProvider must be overridden during bootstrap',
      ),
      name: 'settingsRepository',
    );

/// The live settings state. Boot-critical values (locale, theme, onboarding
/// flag) are persisted synchronously on first read and updated optimistically.
class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).read();

  Future<void> completeOnboarding() async {
    if (state.onboardingCompleted) return;
    state = state.copyWith(onboardingCompleted: true);
    await ref.read(settingsRepositoryProvider).writeOnboardingCompleted(true);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (state.themeMode == mode) return;
    state = state.copyWith(themeMode: mode);
    await ref.read(settingsRepositoryProvider).writeThemeMode(mode);
  }

  Future<void> setLocale(Locale? locale) async {
    if (state.locale == locale) return;
    state = locale == null
        ? state.copyWith(clearLocale: true)
        : state.copyWith(locale: locale);
    await ref.read(settingsRepositoryProvider).writeLocale(locale);
  }

  Future<void> setTextScale(double scale) async {
    final double clamped = scale.clamp(0.8, 1.5);
    if (state.textScale == clamped) return;
    state = state.copyWith(textScale: clamped);
    await ref.read(settingsRepositoryProvider).writeTextScale(clamped);
  }

  Future<void> setNotificationsEnabled(bool value) async {
    if (state.notificationsEnabled == value) return;
    state = state.copyWith(notificationsEnabled: value);
    await ref.read(settingsRepositoryProvider).writeNotificationsEnabled(value);
  }
}

final NotifierProvider<SettingsNotifier, AppSettings> settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(
      SettingsNotifier.new,
      name: 'settings',
    );
