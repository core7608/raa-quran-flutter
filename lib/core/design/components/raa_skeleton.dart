import 'package:material_ui/material_ui.dart';

import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// A pulsing placeholder block used while local data loads.
class RaaSkeleton extends StatefulWidget {
  const RaaSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius = const BorderRadius.all(Radius.circular(RaaRadii.sm)),
  });

  final double? width;
  final double height;
  final BorderRadius borderRadius;

  @override
  State<RaaSkeleton> createState() => _RaaSkeletonState();
}

class _RaaSkeletonState extends State<RaaSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (context.reduceMotion) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color base = context.colorScheme.surfaceContainerHigh;
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double t = 0.45 + (_controller.value * 0.35);
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: base.withValues(alpha: context.reduceMotion ? 0.7 : t),
            borderRadius: widget.borderRadius,
          ),
        );
      },
    );
  }
}

/// A skeleton row for list-shaped content.
class RaaSkeletonListTile extends StatelessWidget {
  const RaaSkeletonListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: RaaSpacing.sm),
      child: Row(
        children: <Widget>[
          RaaSkeleton(
            width: 44,
            height: 44,
            borderRadius: BorderRadius.all(Radius.circular(RaaRadii.md)),
          ),
          SizedBox(width: RaaSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                RaaSkeleton(width: 160),
                SizedBox(height: RaaSpacing.xs),
                RaaSkeleton(width: 96, height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
