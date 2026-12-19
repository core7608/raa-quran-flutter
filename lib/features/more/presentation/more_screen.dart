import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router/routes.dart';
import '../../../core/app_info.dart';
import '../../../core/design/components/raa_list_item.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';

/// The fifth destination: profile, settings and app information.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return RaaScaffold(
      title: context.l10n.moreTitle,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          RaaSpacing.md,
          RaaSpacing.xs,
          RaaSpacing.md,
          RaaSpacing.xxl,
        ),
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: RaaSpacing.md),
            child: Row(
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(RaaRadii.md),
                    ),
                  ),
                  child: Text(
                    'راء',
                    style: context.textTheme.titleLarge?.copyWith(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: RaaSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        context.l10n.appName,
                        style: context.textTheme.titleLarge,
                      ),
                      Text(
                        context.l10n.aboutTagline,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          RaaListItem(
            title: context.l10n.moreProfile,
            leadingIcon: Icons.person_outline,
            showChevron: true,
            onTap: () => context.push(Routes.profile),
          ),
          RaaListItem(
            title: context.l10n.moreSettings,
            leadingIcon: Icons.settings_outlined,
            showChevron: true,
            onTap: () => context.push(Routes.settings),
          ),
          const SizedBox(height: RaaSpacing.sm),
          RaaListItem(
            title: context.l10n.moreSources,
            leadingIcon: Icons.workspace_premium_outlined,
            showChevron: true,
            onTap: () => context.push(Routes.sources),
          ),
          RaaListItem(
            title: context.l10n.morePrivacy,
            leadingIcon: Icons.lock_outline,
            showChevron: true,
            onTap: () => context.push(Routes.privacy),
          ),
          RaaListItem(
            title: context.l10n.moreAbout,
            leadingIcon: Icons.info_outline,
            showChevron: true,
            onTap: () => context.push(Routes.about),
          ),
          const SizedBox(height: RaaSpacing.xxl),
          Center(
            child: Text(
              'RAA ${RaaAppInfo.version}',
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
