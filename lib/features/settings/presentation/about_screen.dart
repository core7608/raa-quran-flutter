import 'package:material_ui/material_ui.dart';

import '../../../core/app_info.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';

/// Application identity and version.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return RaaScaffold(
      title: context.l10n.aboutTitle,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.xl),
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                Container(
                  width: 88,
                  height: 88,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(RaaRadii.xl),
                    ),
                  ),
                  child: Text(
                    'راء',
                    style: context.textTheme.displaySmall?.copyWith(
                      color: scheme.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: RaaSpacing.md),
                Text(
                  context.l10n.appName,
                  style: context.textTheme.headlineMedium,
                ),
                const SizedBox(height: RaaSpacing.xxs),
                Text(
                  context.l10n.aboutTagline,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: RaaSpacing.xxl),
          Text(
            context.l10n.aboutBody,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium,
          ),
          const SizedBox(height: RaaSpacing.xl),
          Center(
            child: Text(
              context.l10n.aboutVersion(RaaAppInfo.version),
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
