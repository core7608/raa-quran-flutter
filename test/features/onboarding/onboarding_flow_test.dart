import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raa/app/raa_app.dart';
import 'package:raa/core/database/enums.dart';
import 'package:raa/core/design/theme/raa_theme.dart';
import 'package:raa/core/errors/result.dart';
import 'package:raa/core/l10n/generated/app_localizations.dart';
import 'package:raa/core/settings/settings_controller.dart';
import 'package:raa/core/settings/settings_repository.dart';
import 'package:raa/core/settings/settings_store.dart';
import 'package:raa/features/onboarding/presentation/onboarding_flow.dart';
import 'package:raa/features/profile/data/profile_repository.dart';
import 'package:raa/features/profile/domain/profile.dart';
import 'package:raa/features/profile/presentation/profile_providers.dart';

import '../../helpers/in_memory_settings_store.dart';

class _FakeProfileRepository implements ProfileRepository {
  Profile? saved;

  @override
  Future<Profile?> get() async => saved;

  @override
  Stream<Profile?> watch() => Stream<Profile?>.value(saved);

  @override
  Future<Result<void>> save({required String name, Gender? gender}) async {
    saved = Profile(name: name, gender: gender);
    return const Success<void>(null);
  }
}

void main() {
  testWidgets('onboarding collects identity and completes locally', (
    WidgetTester tester,
  ) async {
    final InMemorySettingsStore store = InMemorySettingsStore();
    final _FakeProfileRepository profiles = _FakeProfileRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepository(store),
          ),
          profileRepositoryProvider.overrideWithValue(profiles),
        ],
        child: MaterialApp(
          theme: RaaTheme.light(),
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const OnboardingFlow(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Welcome
    expect(find.text('Welcome to RAA'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    // Identity
    await tester.enterText(find.byType(EditableText).first, 'Maryam');
    await tester.ensureVisible(find.text('Female'));
    await tester.tap(find.text('Female'));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Language
    expect(find.text('Choose your language'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Permissions explanation, then finish
    expect(find.text('Permissions, only when needed'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    expect(profiles.saved?.name, 'Maryam');
    expect(profiles.saved?.gender, Gender.female);
    expect(store.getBool(SettingsKeys.onboardingCompleted), isTrue);
  });

  testWidgets('Arabic renders right-to-left with Arabic copy', (
    WidgetTester tester,
  ) async {
    final InMemorySettingsStore store = InMemorySettingsStore();
    await store.setString(SettingsKeys.locale, 'ar');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepository(store),
          ),
        ],
        child: const RaaApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بك في راء'), findsOneWidget);
    final Directionality directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
