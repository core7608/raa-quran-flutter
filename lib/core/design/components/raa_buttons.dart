import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Primary action button; the Material theme supplies RAA's pill shape and
/// height so call sites stay declarative.
class RaaPrimaryButton extends StatelessWidget {
  const RaaPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: RaaSizes.icon),
            const SizedBox(width: RaaSpacing.xs),
          ],
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

/// Secondary action button with the same geometry as [RaaPrimaryButton].
class RaaSecondaryButton extends StatelessWidget {
  const RaaSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: RaaSizes.icon),
            const SizedBox(width: RaaSpacing.xs),
          ],
          Flexible(
            child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

/// A quiet, circular icon button with a mandatory semantic label.
class RaaIconButton extends StatelessWidget {
  const RaaIconButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.filled = false,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return IconButton(
      onPressed: onPressed,
      tooltip: semanticLabel,
      iconSize: RaaSizes.icon,
      style: IconButton.styleFrom(
        minimumSize: const Size.square(RaaSizes.minTapTarget),
        backgroundColor: filled
            ? scheme.surfaceContainerHigh
            : Colors.transparent,
        foregroundColor: scheme.onSurface,
      ),
      icon: Icon(icon),
    );
  }
}
