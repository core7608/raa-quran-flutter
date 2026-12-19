import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router/routes.dart';
import '../../../core/design/components/raa_list_item.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';

/// Hub for every app-level setting.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.settingsTitle,
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: RaaSpacing.md,
          vertical: RaaSpacing.xs,
        ),
        children: <Widget>[
          RaaListItem(
            title: context.l10n.settingsAppearance,
            leadingIcon: Icons.palette_outlined,
            showChevron: true,
            onTap: () => context.push(Routes.appearance),
          ),
          RaaListItem(
            title: context.l10n.settingsLanguage,
            leadingIcon: Icons.translate,
            showChevron: true,
            onTap: () => context.push(Routes.language),
          ),
          RaaListItem(
            title: context.l10n.settingsNotifications,
            leadingIcon: Icons.notifications_none,
            showChevron: true,
            onTap: () => context.push(Routes.notifications),
          ),
          RaaListItem(
            title: context.l10n.settingsAccessibility,
            leadingIcon: Icons.accessibility_new,
            showChevron: true,
            onTap: () => context.push(Routes.accessibility),
          ),
          RaaListItem(
            title: context.l10n.settingsDownloads,
            leadingIcon: Icons.download_outlined,
            showChevron: true,
            onTap: () => context.push(Routes.downloads),
          ),
          const Divider(height: RaaSpacing.xl),
          RaaListItem(
            title: context.l10n.settingsPrivacy,
            leadingIcon: Icons.lock_outline,
            showChevron: true,
            onTap: () => context.push(Routes.privacy),
          ),
          RaaListItem(
            title: context.l10n.settingsSources,
            leadingIcon: Icons.workspace_premium_outlined,
            showChevron: true,
            onTap: () => context.push(Routes.sources),
          ),
          RaaListItem(
            title: context.l10n.settingsAbout,
            leadingIcon: Icons.info_outline,
            showChevron: true,
            onTap: () => context.push(Routes.about),
          ),
        ],
      ),
    );
  }
}
