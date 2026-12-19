import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_selectable_tile.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../../core/settings/app_settings.dart';
import '../../../core/settings/settings_controller.dart';

/// Interface language: Arabic, English, or follow the device.
class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppSettings settings = ref.watch(settingsProvider);
    final SettingsNotifier notifier = ref.read(settingsProvider.notifier);

    return RaaScaffold(
      title: context.l10n.settingsLanguage,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: RaaSpacing.sm),
            child: Text(
              context.l10n.languageTitle,
              style: context.textTheme.titleMedium,
            ),
          ),
          RaaSelectableTile(
            title: context.l10n.languageSystem,
            leadingIcon: Icons.language,
            selected: settings.locale == null,
            onTap: () => notifier.setLocale(null),
          ),
          RaaSelectableTile(
            title: context.l10n.languageNameArabic,
            selected: settings.locale?.languageCode == 'ar',
            onTap: () => notifier.setLocale(const Locale('ar')),
          ),
          RaaSelectableTile(
            title: context.l10n.languageNameEnglish,
            selected: settings.locale?.languageCode == 'en',
            onTap: () => notifier.setLocale(const Locale('en')),
          ),
        ],
      ),
    );
  }
}
