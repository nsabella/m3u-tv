import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/shared/duplicate_variant_picker.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('lists the copies best-first and reports the chosen one', (
    tester,
  ) async {
    final chosen = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: TextButton(
                onPressed: () => showDuplicateVariantPicker(
                  context,
                  title: 'Choose a version',
                  choices: [
                    for (final (label, subtitle) in [
                      ('EN - The Movie (2020)', '|EN| MOVIES · MKV'),
                      ('SC-4K - The Movie (2020)', '|SCA| NORDIC 4K · MKV'),
                    ])
                      DuplicateVariantChoice(
                        label: label,
                        subtitle: subtitle,
                        icon: Icons.movie,
                        onSelected: () => chosen.add(label),
                      ),
                  ],
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text('Choose a version'), findsOneWidget);
    expect(find.text('EN - The Movie (2020)'), findsOneWidget);
    expect(find.text('SC-4K - The Movie (2020)'), findsOneWidget);
    expect(find.text('|SCA| NORDIC 4K · MKV'), findsOneWidget);

    await tester.tap(find.text('SC-4K - The Movie (2020)'));
    await tester.pumpAndSettle();

    expect(chosen, ['SC-4K - The Movie (2020)']);
    expect(find.text('Choose a version'), findsNothing);
  });
}
