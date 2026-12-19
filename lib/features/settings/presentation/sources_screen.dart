import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';

/// Content provenance and open-source attribution.
class SourcesScreen extends StatelessWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return RaaScaffold(
      title: context.l10n.sourcesTitle,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          Text(
            context.l10n.sourcesBody,
            style: context.textTheme.bodyLarge,
          ),
          const SizedBox(height: RaaSpacing.xl),
          Text(
            context.l10n.sourcesFontAttribution,
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: RaaSpacing.sm),
          Text(
            context.l10n.sourcesPackageAttribution,
            style: context.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
