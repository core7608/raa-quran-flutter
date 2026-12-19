import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/raa_platform.dart';
import '../theme/raa_theme_extension.dart';

/// Adaptive page scaffold.
///
/// On iOS it renders a [CupertinoPageScaffold] with a native navigation bar;
/// on Android a Material 3 [Scaffold] with an [AppBar]. Keeping this in one
/// place is what lets every screen feel native on both platforms.
class RaaScaffold extends StatelessWidget {
  const RaaScaffold({
    super.key,
    this.title,
    required this.body,
    this.trailing,
    this.showBackButton = true,
    this.bottomBar,
  });

  final String? title;
  final Widget body;
  final Widget? trailing;
  final bool showBackButton;
  final Widget? bottomBar;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final bool canPop = ModalRoute.of(context)?.canPop ?? false;
    final Widget content = bottomBar == null
        ? body
        : Column(
            children: <Widget>[
              Expanded(child: body),
              bottomBar!,
            ],
          );

    if (RaaPlatform.isIOS) {
      return CupertinoPageScaffold(
        backgroundColor: scheme.surfaceContainerLowest,
        navigationBar: title == null
            ? null
            : CupertinoNavigationBar(
                middle: Text(title!),
                trailing: trailing,
                leading: showBackButton && canPop
                    ? CupertinoNavigationBarBackButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                      )
                    : null,
                backgroundColor:
                    scheme.surfaceContainerLowest.withValues(alpha: 0.92),
                border: Border(
                  bottom: BorderSide(
                    color: scheme.outlineVariant,
                    width: 0.5,
                  ),
                ),
              ),
        child: SafeArea(
          top: title == null,
          bottom: false,
          child: content,
        ),
      );
    }

    return Scaffold(
      appBar: title == null
          ? null
          : AppBar(
              title: Text(title!),
              actions: trailing == null
                  ? null
                  : <Widget>[trailing!, const SizedBox(width: 8)],
            ),
      body: SafeArea(
        top: title == null,
        bottom: false,
        child: content,
      ),
    );
  }
}
