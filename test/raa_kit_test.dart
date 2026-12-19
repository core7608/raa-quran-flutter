import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raa/raa.dart';

/// Guards the public API surface: `package:raa/raa.dart` must export a
/// working theme and components so other applications can depend on it.
void main() {
  testWidgets('RAA Kit renders theme and components', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: RaaTheme.light(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Column(
                children: <Widget>[
                  const RaaSectionHeader('Section'),
                  RaaCard(
                    child: Text(
                      'content',
                      style: context.textTheme.bodyMedium,
                    ),
                  ),
                  const RaaEmptyState(
                    icon: Icons.menu_book_outlined,
                    title: 'Empty',
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );

    expect(find.text('Section'), findsOneWidget);
    expect(find.text('content'), findsOneWidget);
    expect(find.text('Empty'), findsOneWidget);
  });

  test('tokens and settings model are exported', () {
    expect(RaaPalette.warmIvory, const Color(0xFFF5F4EE));
    expect(RaaSpacing.md, 16);
    const AppSettings settings = AppSettings(textScale: 1.2);
    expect(settings.textScale, 1.2);
    expect(RaaPlatform.isIOS || RaaPlatform.isAndroid, isTrue);
  });
}
