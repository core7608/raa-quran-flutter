import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/enums.dart';
import '../../../core/design/components/raa_buttons.dart';
import '../../../core/design/components/raa_scaffold.dart';
import '../../../core/design/components/raa_selectable_tile.dart';
import '../../../core/design/components/raa_states.dart';
import '../../../core/design/components/raa_text_field.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../../core/errors/result.dart';
import '../domain/profile.dart';
import 'profile_providers.dart';

/// Edit the local profile collected during onboarding.
class ProfileEditScreen extends ConsumerWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<Profile?> profile = ref.watch(profileProvider);

    return RaaScaffold(
      title: context.l10n.profileTitle,
      body: profile.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (Object error, StackTrace stack) => RaaErrorState(
          title: context.l10n.errorGenericTitle,
          body: context.l10n.errorGenericBody,
          onRetry: () => ref.invalidate(profileProvider),
          retryLabel: context.l10n.retry,
        ),
        data: (Profile? value) => _ProfileForm(initial: value),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({this.initial});

  final Profile? initial;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final TextEditingController _name = TextEditingController(
    text: widget.initial?.name ?? '',
  );
  late Gender? _gender = widget.initial?.gender;
  String? _nameError;
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final String name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = context.l10n.onboardingNameRequired);
      return;
    }
    setState(() {
      _nameError = null;
      _saving = true;
    });
    final Result<void> result = await ref
        .read(profileRepositoryProvider)
        .save(name: name, gender: _gender);
    if (!mounted) return;
    setState(() => _saving = false);
    if (result is FailureResult<void>) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.errorGenericBody)));
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.profileSaved)));
    if (context.canPop()) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(RaaSpacing.md),
      children: <Widget>[
        RaaTextField(
          controller: _name,
          label: context.l10n.profileName,
          hint: context.l10n.onboardingNameHint,
          errorText: _nameError,
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.done,
          textCapitalization: TextCapitalization.words,
          autofillHints: const <String>[AutofillHints.name],
        ),
        const SizedBox(height: RaaSpacing.xl),
        Text(context.l10n.profileGender, style: context.textTheme.titleMedium),
        const SizedBox(height: RaaSpacing.sm),
        RaaSelectableTile(
          title: context.l10n.genderMale,
          selected: _gender == Gender.male,
          onTap: () => setState(() => _gender = Gender.male),
        ),
        RaaSelectableTile(
          title: context.l10n.genderFemale,
          selected: _gender == Gender.female,
          onTap: () => setState(() => _gender = Gender.female),
        ),
        RaaSelectableTile(
          title: context.l10n.genderPreferNotToSay,
          selected: _gender == Gender.preferNotToSay,
          onTap: () => setState(() => _gender = Gender.preferNotToSay),
        ),
        const SizedBox(height: RaaSpacing.xxl),
        RaaPrimaryButton(
          label: context.l10n.save,
          onPressed: _saving ? null : _save,
        ),
      ],
    );
  }
}
