@Tags(<String>['golden'])
library;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raa/app/raa_app.dart';
import 'package:raa/core/database/app_database.dart';
import 'package:raa/core/platform/raa_platform.dart';
import 'package:raa/core/settings/settings_controller.dart';
import 'package:raa/core/settings/settings_repository.dart';
import 'package:raa/core/settings/settings_store.dart';
import 'package:raa/features/home/presentation/home_providers.dart';
import 'package:raa/features/profile/domain/profile.dart';
import 'package:raa/features/profile/presentation/profile_providers.dart';

import '../helpers/in_memory_settings_store.dart';

/// Screenshot goldens. They are tagged `golden` and excluded from CI because
/// text rasterization differs between host platforms:
///   flutter test --update-goldens test/goldens
Future<void> _loadFonts() async {
  final FontLoader loader = FontLoader('IBM Plex Sans Arabic');
  for (final String asset in <String>[
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Medium.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-SemiBold.ttf',
    'assets/fonts/ibm_plex_sans_arabic/IBMPlexSansArabic-Bold.ttf',
  ]) {
    loader.addFont(rootBundle.load(asset));
  }
  await loader.load();

  // Icon fonts are cosmetic in screenshots; never fail the golden for them.
  for (final (String family, String asset) in <(String, String)>[
    ('MaterialIcons', 'fonts/MaterialIcons-Regular.otf'),
    (
      'packages/cupertino_icons/CupertinoIcons',
      'packages/cupertino_icons/assets/CupertinoIcons.ttf',
    ),
  ]) {
    try {
      final FontLoader iconLoader = FontLoader(family)
        ..addFont(rootBundle.load(asset));
      await iconLoader.load();
    } catch (_) {
      // Ignore: the golden still verifies layout and typography.
    }
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await _loadFonts();
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    String? locale,
    bool onboarded = false,
    String themeMode = 'light',
    RaaPlatformTarget target = RaaPlatformTarget.android,
  }) async {
    RaaPlatform.debugOverride = target;
    addTearDown(() => RaaPlatform.debugOverride = null);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final InMemorySettingsStore store = InMemorySettingsStore();
    if (locale != null) {
      await store.setString(SettingsKeys.locale, locale);
    }
    await store.setString(SettingsKeys.themeMode, themeMode);
    if (onboarded) {
      await store.setBool(SettingsKeys.onboardingCompleted, true);
    }

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(
            SettingsRepository(store),
          ),
          profileProvider.overrideWith(
            (Ref ref) => Stream<Profile?>.value(const Profile(name: 'مريم')),
          ),
          latestReadingProgressProvider.overrideWith(
            (Ref ref) => Stream<ReadingProgressEntry?>.value(null),
          ),
          recentReadingHistoryProvider.overrideWith(
            (Ref ref) => Stream<List<ReadingHistoryEntry>>.value(
              const <ReadingHistoryEntry>[],
            ),
          ),
        ],
        child: const RaaApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('onboarding welcome - Arabic light', (WidgetTester tester) async {
    await pumpApp(tester, locale: 'ar');
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/onboarding_welcome_ar_light.png'),
    );
  });

  testWidgets('onboarding identity - Arabic light iOS', (
    WidgetTester tester,
  ) async {
    await pumpApp(tester, locale: 'ar', target: RaaPlatformTarget.ios);
    await tester.tap(find.text('ابدأ'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/onboarding_identity_ar_light_ios.png'),
    );
  });

  testWidgets('home - Arabic light Android', (WidgetTester tester) async {
    await pumpApp(tester, locale: 'ar', onboarded: true);
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/home_ar_light_android.png'),
    );
  });

  testWidgets('home - Arabic light iOS', (WidgetTester tester) async {
    await pumpApp(
      tester,
      locale: 'ar',
      onboarded: true,
      target: RaaPlatformTarget.ios,
    );
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/home_ar_light_ios.png'),
    );
  });

  testWidgets('home - English dark', (WidgetTester tester) async {
    await pumpApp(tester, locale: 'en', onboarded: true, themeMode: 'dark');
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/home_en_dark_android.png'),
    );
  });

  testWidgets('settings - English light', (WidgetTester tester) async {
    await pumpApp(tester, locale: 'en', onboarded: true);
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/settings_en_light_android.png'),
    );
  });

  testWidgets('quran empty state - Arabic light', (WidgetTester tester) async {
    await pumpApp(tester, locale: 'ar', onboarded: true);
    await tester.tap(
      find.descendant(
        of: find.byType(GlassTabBar),
        matching: find.byIcon(Icons.menu_book_outlined),
      ),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(RaaApp),
      matchesGoldenFile('expected/quran_empty_ar_light_android.png'),
    );
  });
}
