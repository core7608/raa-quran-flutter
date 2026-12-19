import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_selectable_tile.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/settings_controller.dart';

/// Theme mode picker: light (default), dark or system.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppSettings settings = ref.watch(settingsProvider);
    final SettingsNotifier notifier = ref.read(settingsProvider.notifier);

    String labelFor(ThemeMode mode) => switch (mode) {
          ThemeMode.light => context.l10n.themeLight,
          ThemeMode.dark => context.l10n.themeDark,
          ThemeMode.system => context.l10n.themeSystem,
        };

    IconData iconFor(ThemeMode mode) => switch (mode) {
          ThemeMode.light => Icons.light_mode_outlined,
          ThemeMode.dark => Icons.dark_mode_outlined,
          ThemeMode.system => Icons.brightness_auto_outlined,
        };

    return RaaScaffold(
      title: context.l10n.settingsAppearance,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: RaaSpacing.sm),
            child: Text(
              context.l10n.themeModeTitle,
              style: context.textTheme.titleMedium,
            ),
          ),
          for (final ThemeMode mode in ThemeMode.values)
            RaaSelectableTile(
              title: labelFor(mode),
              leadingIcon: iconFor(mode),
              selected: settings.themeMode == mode,
              onTap: () => notifier.setThemeMode(mode),
            ),
        ],
      ),
    );
  }
}
