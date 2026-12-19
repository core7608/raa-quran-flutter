import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Library tab. The reading room, categories and book reader arrive in
/// Phase 3.
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.libraryTitle,
      body: RaaEmptyState(
        imageAsset: 'assets/images/library-arch.webp',
        title: context.l10n.libraryEmptyTitle,
        body: context.l10n.libraryEmptyBody,
      ),
    );
  }
}
