import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Designed empty state: a quiet icon medallion (or an image), a short title
/// and an optional explanation or action.
class RaaEmptyState extends StatelessWidget {
  const RaaEmptyState({
    super.key,
    this.icon,
    this.imageAsset,
    required this.title,
    this.body,
    this.action,
  }) : assert(
         icon != null || imageAsset != null,
         'Provide an icon or an image for the empty state',
       );

  final IconData? icon;
  final String? imageAsset;
  final String title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(RaaSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (imageAsset != null)
              ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(RaaRadii.lg),
                ),
                child: Image.asset(
                  imageAsset!,
                  width: 280,
                  height: 140,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHigh,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 30, color: scheme.onSurfaceVariant),
              ),
            const SizedBox(height: RaaSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            if (body != null) ...<Widget>[
              const SizedBox(height: RaaSpacing.xs),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            if (action != null) ...<Widget>[
              const SizedBox(height: RaaSpacing.xl),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

/// Designed error state with a retry affordance.
class RaaErrorState extends StatelessWidget {
  const RaaErrorState({
    super.key,
    required this.title,
    this.body,
    this.onRetry,
    this.retryLabel,
  });

  final String title;
  final String? body;
  final VoidCallback? onRetry;
  final String? retryLabel;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(RaaSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: scheme.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.error_outline, size: 30, color: scheme.error),
            ),
            const SizedBox(height: RaaSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
            if (body != null) ...<Widget>[
              const SizedBox(height: RaaSpacing.xs),
              Text(
                body!,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
            if (onRetry != null && retryLabel != null) ...<Widget>[
              const SizedBox(height: RaaSpacing.xl),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: 18),
                label: Text(retryLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
