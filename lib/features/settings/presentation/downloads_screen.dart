import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Download management. Nothing can be downloaded in Phase 1, so the page
/// shows an honest empty state; Quran pages, audio and books will populate
/// it from Phase 2 onward.
class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.settingsDownloads,
      body: RaaEmptyState(
        icon: Icons.download_outlined,
        title: context.l10n.downloadsEmptyTitle,
        body: context.l10n.downloadsEmptyBody,
      ),
    );
  }
}
