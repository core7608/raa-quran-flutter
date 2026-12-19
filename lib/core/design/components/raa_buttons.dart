import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/raa_platform.dart';
import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// Primary action button: a prominent Liquid Glass capsule on iOS and a
/// Material 3 filled button on Android.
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
    final Widget labelRow = Row(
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
    );

    if (RaaPlatform.isIOS) {
      final ColorScheme scheme = context.colorScheme;
      final Widget glass = Semantics(
        button: true,
        label: label,
        child: GlassButton.custom(
          onTap: onPressed ?? () {},
          style: GlassButtonStyle.prominent,
          shape: LiquidRoundedRectangle(borderRadius: RaaRadii.pill),
          tintColor: scheme.primary,
          height: RaaSizes.buttonHeight,
          width: double.infinity,
          child: DefaultTextStyle.merge(
            style: context.textTheme.labelLarge?.copyWith(
              color: scheme.onPrimary,
            ),
            child: IconTheme.merge(
              data: IconThemeData(color: scheme.onPrimary),
              child: labelRow,
            ),
          ),
        ),
      );
      return onPressed == null
          ? Opacity(opacity: 0.5, child: IgnorePointer(child: glass))
          : glass;
    }

    return FilledButton(onPressed: onPressed, child: labelRow);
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
    final Widget labelRow = Row(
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
    );

    if (RaaPlatform.isIOS) {
      final ColorScheme scheme = context.colorScheme;
      final Widget glass = Semantics(
        button: true,
        label: label,
        child: GlassButton.custom(
          onTap: onPressed ?? () {},
          style: GlassButtonStyle.clear,
          shape: LiquidRoundedRectangle(borderRadius: RaaRadii.pill),
          height: RaaSizes.buttonHeight,
          width: double.infinity,
          child: DefaultTextStyle.merge(
            style: context.textTheme.labelLarge?.copyWith(
              color: scheme.onSurface,
            ),
            child: IconTheme.merge(
              data: IconThemeData(color: scheme.onSurface),
              child: labelRow,
            ),
          ),
        ),
      );
      return onPressed == null
          ? Opacity(opacity: 0.5, child: IgnorePointer(child: glass))
          : glass;
    }

    return OutlinedButton(onPressed: onPressed, child: labelRow);
  }
}

/// A quiet circular icon button with a mandatory semantic label. iOS renders
/// it as a Liquid Glass circle; Android as a Material icon button.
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

    if (RaaPlatform.isIOS) {
      return Semantics(
        button: true,
        label: semanticLabel,
        child: GlassIconButton(
          icon: Icon(icon, size: RaaSizes.icon),
          onPressed: onPressed,
          iconColor: filled ? scheme.primary : scheme.onSurface,
        ),
      );
    }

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
