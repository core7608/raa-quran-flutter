import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Quran tab. Reading, the Mushaf and audio arrive in Phase 2; this is an
/// honest, designed state rather than a fake reader.
class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.quranTitle,
      body: RaaEmptyState(
        imageAsset: 'assets/images/mushaf-cover.webp',
        title: context.l10n.quranEmptyTitle,
        body: context.l10n.quranEmptyBody,
      ),
    );
  }
}
