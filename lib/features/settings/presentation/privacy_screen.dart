import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';

/// Plain-language explanation of what RAA stores and where.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.privacyTitle,
      body: ListView(
        padding: const EdgeInsets.all(RaaSpacing.md),
        children: <Widget>[
          Text(
            context.l10n.privacyBody,
            style: context.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
