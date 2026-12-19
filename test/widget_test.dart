import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:raa/app/raa_app.dart';
import 'package:raa/core/settings/settings_controller.dart';
import 'package:raa/core/settings/settings_repository.dart';

import 'helpers/in_memory_settings_store.dart';

void main() {
  testWidgets('first launch is redirected to onboarding', (
    WidgetTester tester,
  ) async {
    final InMemorySettingsStore store = InMemorySettingsStore();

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

    expect(find.text('Welcome to RAA'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });
}
