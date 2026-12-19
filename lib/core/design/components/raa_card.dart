import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_colors.dart';
import '../tokens/raa_spacing.dart';

/// Flat, hairline-bordered content card. RAA avoids heavy shadows; depth is
/// communicated with tone and borders.
class RaaCard extends StatelessWidget {
  const RaaCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(RaaSpacing.md),
    this.margin,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: RaaRadii.card,
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// An image-backed card with a legibility gradient. When the asset is
/// missing it degrades to a calm sage surface instead of a broken image.
class RaaImageCard extends StatelessWidget {
  const RaaImageCard({
    super.key,
    required this.imageAsset,
    required this.title,
    this.subtitle,
    this.onTap,
    this.height = RaaSizes.imageCardHeight,
    this.width,
  });

  final String imageAsset;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final RaaColors brand = context.raaColors;
    return SizedBox(
      height: height,
      width: width,
      child: Material(
        clipBehavior: Clip.antiAlias,
        borderRadius: RaaRadii.card,
        color: scheme.surfaceContainerHigh,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              Image.asset(
                imageAsset,
                fit: BoxFit.cover,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => ColoredBox(
                  color: scheme.surfaceContainerHigh,
                  child: Icon(
                    Icons.image_outlined,
                    color: scheme.onSurfaceVariant,
                    size: RaaSizes.iconLg,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: brand.imageOverlay,
                  ),
                ),
              ),
              PositionedDirectional(
                start: RaaSpacing.md,
                end: RaaSpacing.md,
                bottom: RaaSpacing.md,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: Colors.white.withValues(alpha: 0.86),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
