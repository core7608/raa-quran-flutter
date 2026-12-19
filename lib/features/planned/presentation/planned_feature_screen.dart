import 'package:material_ui/material_ui.dart';

import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/theme/raa_theme_extension.dart';

/// Honest placeholder for a feature that is scheduled for a later phase.
///
/// It explains the status instead of pretending to work. No calculation or
/// interaction is simulated.
class PlannedFeatureScreen extends StatelessWidget {
  const PlannedFeatureScreen({super.key, required this.featureId});

  final String featureId;

  @override
  Widget build(BuildContext context) {
    final (IconData icon, String title, String body) = switch (featureId) {
      'listen' => (
        Icons.headphones_outlined,
        context.l10n.quickListen,
        context.l10n.plannedListenBody,
      ),
      'prayer-times' => (
        Icons.schedule_outlined,
        context.l10n.quickPrayerTimes,
        context.l10n.plannedPrayerTimesBody,
      ),
      'qibla' => (
        Icons.explore_outlined,
        context.l10n.quickQibla,
        context.l10n.plannedQiblaBody,
      ),
      _ => (
        Icons.auto_awesome_outlined,
        context.l10n.comingSoon,
        context.l10n.laterPhase,
      ),
    };

    return RaaScaffold(
      title: title,
      body: RaaEmptyState(
        icon: icon,
        imageAsset: featureId == 'listen'
            ? 'assets/images/listen-leaves.webp'
            : null,
        title: context.l10n.comingSoon,
        body: body,
      ),
    );
  }
}
