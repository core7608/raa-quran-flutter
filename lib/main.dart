import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import 'app/raa_app.dart';
import 'core/platform/raa_platform.dart';
import 'core/settings/settings_controller.dart';
import 'core/settings/settings_repository.dart';
import 'core/settings/settings_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Date symbols for every supported locale (Arabic is a first-class locale).
  await initializeDateFormatting();

  // Pre-warm Liquid Glass shaders on Apple platforms (no-op cost elsewhere).
  if (RaaPlatform.isAppleFamily) {
    await LiquidGlassWidgets.initialize();
  }

  // Lightweight settings are read synchronously so the first frame already
  // knows the language, theme and whether onboarding is complete.
  final SharedPreferencesSettingsStore store =
      await SharedPreferencesSettingsStore.open();

  runApp(
    ProviderScope(
      overrides: [
        settingsRepositoryProvider.overrideWithValue(SettingsRepository(store)),
      ],
      child: const RaaApp(),
    ),
  );
}
