import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Notification preferences.
///
/// No notification is scheduled in Phase 1, so instead of toggles that do
/// nothing this page explains exactly when they will appear and when the
/// permission will be requested.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RaaScaffold(
      title: context.l10n.settingsNotifications,
      body: RaaEmptyState(
        icon: Icons.notifications_none,
        title: context.l10n.notificationsEmptyTitle,
        body: context.l10n.notificationsEmptyBody,
      ),
    );
  }
}
