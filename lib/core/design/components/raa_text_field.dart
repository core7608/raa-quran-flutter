import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../../platform/raa_platform.dart';
import '../theme/raa_theme_extension.dart';
import '../tokens/raa_spacing.dart';

/// RAA's styled text field: Liquid Glass on iOS, Material on Android.
class RaaTextField extends StatelessWidget {
  const RaaTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.errorText,
    this.obscureText = false,
    this.maxLines = 1,
    this.textInputAction,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final String? errorText;
  final bool obscureText;
  final int maxLines;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final Widget field = RaaPlatform.isIOS
        ? GlassTextField(
            controller: controller,
            focusNode: focusNode,
            placeholder: hint,
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
            obscureText: obscureText,
            maxLines: maxLines,
            enabled: enabled,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            textCapitalization: textCapitalization,
            autofillHints: autofillHints?.toList() ?? const <String>[],
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            textStyle: context.textTheme.bodyLarge,
            placeholderStyle: context.textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
            height: RaaSizes.fieldHeight,
            shape: const LiquidRoundedRectangle(borderRadius: RaaRadii.md),
          )
        : TextField(
            controller: controller,
            focusNode: focusNode,
            obscureText: obscureText,
            maxLines: maxLines,
            enabled: enabled,
            textInputAction: textInputAction,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            autofillHints: autofillHints,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: prefixIcon == null
                  ? null
                  : Icon(prefixIcon, size: 20),
              errorText: errorText,
            ),
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (label != null) ...<Widget>[
          Text(label!, style: context.textTheme.labelLarge),
          const SizedBox(height: RaaSpacing.xs),
        ],
        field,
        if (RaaPlatform.isIOS && errorText != null) ...<Widget>[
          const SizedBox(height: RaaSpacing.xxs),
          Text(
            errorText!,
            style: context.textTheme.bodySmall?.copyWith(color: scheme.error),
          ),
        ],
      ],
    );
  }
}

/// Search field with a leading magnifier and a clear affordance.
class RaaSearchField extends StatefulWidget {
  const RaaSearchField({super.key, this.hint, this.onChanged, this.controller});

  final String? hint;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  @override
  State<RaaSearchField> createState() => _RaaSearchFieldState();
}

class _RaaSearchFieldState extends State<RaaSearchField> {
  late final TextEditingController _controller =
      widget.controller ?? TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  void _onTextChanged() => setState(() {});

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (RaaPlatform.isIOS) {
      return GlassSearchBar(
        controller: _controller,
        placeholder: widget.hint ?? context.l10n.search,
        onChanged: widget.onChanged,
        textStyle: context.textTheme.bodyLarge,
        placeholderStyle: context.textTheme.bodyLarge?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      );
    }

    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: const Icon(Icons.search, size: 20),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close, size: 18),
                onPressed: () {
                  _controller.clear();
                  widget.onChanged?.call('');
                },
              ),
      ),
    );
  }
}
