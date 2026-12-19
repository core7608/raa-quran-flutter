import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/database/enums.dart';
import '../../../core/design/components/raa_buttons.dart';
import '../../../core/design/components/raa_selectable_tile.dart';
import '../../../core/design/components/raa_text_field.dart';
import '../../../core/design/theme/raa_theme_extension.dart';
import '../../../core/design/tokens/raa_motion.dart';
import '../../../core/design/tokens/raa_spacing.dart';
import '../../../core/errors/result.dart';
import '../../../core/settings/settings_controller.dart';
import '../../profile/presentation/profile_providers.dart';

/// First-run flow: welcome, identity, language, permission expectations.
///
/// No permission is requested here: RAA only asks when a feature actually
/// needs it, so this step explains that policy instead of prompting.
class OnboardingFlow extends ConsumerStatefulWidget {
  const OnboardingFlow({super.key});

  @override
  ConsumerState<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends ConsumerState<OnboardingFlow> {
  static const int _pageCount = 4;

  final PageController _pageController = PageController();
  final TextEditingController _name = TextEditingController();

  int _page = 0;
  Gender? _gender;
  String? _nameError;
  bool _finishing = false;

  @override
  void dispose() {
    _pageController.dispose();
    _name.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    setState(() => _page = page);
    _pageController.animateToPage(
      page,
      duration: RaaMotion.slow,
      curve: RaaMotion.inOut,
    );
  }

  void _next() {
    if (_page == 1 && _name.text.trim().isEmpty) {
      setState(() => _nameError = context.l10n.onboardingNameRequired);
      return;
    }
    if (_page < _pageCount - 1) _goTo(_page + 1);
  }

  Future<void> _finish() async {
    if (_finishing) return;
    if (_name.text.trim().isEmpty) {
      _goTo(1);
      setState(() => _nameError = context.l10n.onboardingNameRequired);
      return;
    }
    setState(() => _finishing = true);
    final Result<void> result = await ref
        .read(profileRepositoryProvider)
        .save(name: _name.text.trim(), gender: _gender);
    if (!mounted) return;
    if (result is FailureResult<void>) {
      setState(() => _finishing = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.errorGenericBody)));
      return;
    }
    // Completing onboarding flips the router redirect to /home.
    await ref.read(settingsProvider.notifier).completeOnboarding();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    final bool isLast = _page == _pageCount - 1;

    return Scaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (int index) => setState(() => _page = index),
                children: <Widget>[
                  const _WelcomeStep(),
                  _IdentityStep(
                    name: _name,
                    nameError: _nameError,
                    gender: _gender,
                    onGenderChanged: (Gender? gender) =>
                        setState(() => _gender = gender),
                    onNameChanged: () {
                      if (_nameError != null) {
                        setState(() => _nameError = null);
                      }
                    },
                  ),
                  const _LanguageStep(),
                  const _PermissionsStep(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                RaaSpacing.xl,
                RaaSpacing.md,
                RaaSpacing.xl,
                RaaSpacing.lg,
              ),
              child: Column(
                children: <Widget>[
                  _StepDots(count: _pageCount, active: _page),
                  const SizedBox(height: RaaSpacing.lg),
                  RaaPrimaryButton(
                    label: _page == 0 || isLast
                        ? context.l10n.start
                        : context.l10n.next,
                    onPressed: _finishing ? null : (isLast ? _finish : _next),
                  ),
                  if (_page > 0) ...<Widget>[
                    const SizedBox(height: RaaSpacing.xs),
                    TextButton(
                      onPressed: () => _goTo(_page - 1),
                      child: Text(context.l10n.back),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WelcomeStep extends StatelessWidget {
  const _WelcomeStep();

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: RaaSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 104,
              height: 104,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: const BorderRadius.all(
                  Radius.circular(RaaRadii.xxl),
                ),
              ),
              child: Text(
                'راء',
                style: context.textTheme.displaySmall?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: RaaSpacing.xxl),
            Text(
              context.l10n.onboardingWelcomeTitle,
              textAlign: TextAlign.center,
              style: context.textTheme.headlineMedium,
            ),
            const SizedBox(height: RaaSpacing.xs),
            Text(
              context.l10n.onboardingWelcomeBody,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IdentityStep extends StatelessWidget {
  const _IdentityStep({
    required this.name,
    required this.nameError,
    required this.gender,
    required this.onGenderChanged,
    required this.onNameChanged,
  });

  final TextEditingController name;
  final String? nameError;
  final Gender? gender;
  final ValueChanged<Gender?> onGenderChanged;
  final VoidCallback onNameChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: RaaSpacing.xl,
        vertical: RaaSpacing.xl,
      ),
      children: <Widget>[
        Text(
          context.l10n.onboardingNameTitle,
          style: context.textTheme.headlineSmall,
        ),
        const SizedBox(height: RaaSpacing.lg),
        RaaTextField(
          controller: name,
          hint: context.l10n.onboardingNameHint,
          errorText: nameError,
          prefixIcon: Icons.person_outline,
          textInputAction: TextInputAction.done,
          textCapitalization: TextCapitalization.words,
          autofillHints: const <String>[AutofillHints.name],
          onChanged: (_) => onNameChanged(),
        ),
        const SizedBox(height: RaaSpacing.xxl),
        Text(
          context.l10n.onboardingGenderTitle,
          style: context.textTheme.titleMedium,
        ),
        const SizedBox(height: RaaSpacing.sm),
        RaaSelectableTile(
          title: context.l10n.genderMale,
          selected: gender == Gender.male,
          onTap: () => onGenderChanged(Gender.male),
        ),
        RaaSelectableTile(
          title: context.l10n.genderFemale,
          selected: gender == Gender.female,
          onTap: () => onGenderChanged(Gender.female),
        ),
        RaaSelectableTile(
          title: context.l10n.genderPreferNotToSay,
          selected: gender == Gender.preferNotToSay,
          onTap: () => onGenderChanged(Gender.preferNotToSay),
        ),
      ],
    );
  }
}

class _LanguageStep extends ConsumerWidget {
  const _LanguageStep();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? selected = ref.watch(settingsProvider).locale?.languageCode;
    final String current =
        selected ?? Localizations.localeOf(context).languageCode;

    void select(String code) {
      ref.read(settingsProvider.notifier).setLocale(Locale(code));
    }

    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: RaaSpacing.xl,
        vertical: RaaSpacing.xl,
      ),
      children: <Widget>[
        Text(
          context.l10n.onboardingLanguageTitle,
          style: context.textTheme.headlineSmall,
        ),
        const SizedBox(height: RaaSpacing.xs),
        Text(
          context.l10n.onboardingLanguageBody,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: RaaSpacing.xl),
        RaaSelectableTile(
          title: context.l10n.languageNameArabic,
          selected: current == 'ar',
          leadingIcon: Icons.translate,
          onTap: () => select('ar'),
        ),
        RaaSelectableTile(
          title: context.l10n.languageNameEnglish,
          selected: current == 'en',
          leadingIcon: Icons.translate,
          onTap: () => select('en'),
        ),
      ],
    );
  }
}

class _PermissionsStep extends StatelessWidget {
  const _PermissionsStep();

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: RaaSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shield_outlined,
                size: 30,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: RaaSpacing.md),
            Text(
              context.l10n.onboardingPermissionsTitle,
              textAlign: TextAlign.center,
              style: context.textTheme.headlineSmall,
            ),
            const SizedBox(height: RaaSpacing.xs),
            Text(
              context.l10n.onboardingPermissionsBody,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: RaaSpacing.lg),
            Text(
              context.l10n.onboardingReadyBody,
              textAlign: TextAlign.center,
              style: context.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  const _StepDots({required this.count, required this.active});

  final int count;
  final int active;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = context.colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        for (int i = 0; i < count; i++)
          AnimatedContainer(
            duration: RaaMotion.base,
            curve: RaaMotion.standard,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == active ? 20 : 6,
            height: 6,
            decoration: BoxDecoration(
              color: i == active ? scheme.primary : scheme.outlineVariant,
              borderRadius: const BorderRadius.all(
                Radius.circular(RaaRadii.pill),
              ),
            ),
          ),
      ],
    );
  }
}
