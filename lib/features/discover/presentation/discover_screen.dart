import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Discover tab. Featured content will appear here as it is added; nothing
/// is invented in the meantime.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.discoverTitle,
      body: RaaEmptyState(
        imageAsset: 'assets/images/discover-paper.webp',
        title: context.l10n.discoverEmptyTitle,
        body: context.l10n.discoverEmptyBody,
      ),
    );
  }
}
