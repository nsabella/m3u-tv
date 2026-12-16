import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/shared/marquee_text.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const longText = 'A Very Long Regional Sports Network Name HD';
  const style = TextStyle(fontSize: 20);

  Widget buildMarquee({
    String text = longText,
    bool active = true,
    double width = 80,
    bool disableAnimations = false,
  }) {
    return MaterialApp(
      home: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(disableAnimations: disableAnimations),
          child: Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: width,
                child: MarqueeText(text, style: style, active: active),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Finder scrollable() => find.descendant(
    of: find.byType(MarqueeText),
    matching: find.byType(Scrollable),
  );

  double offset(WidgetTester tester) =>
      tester.state<ScrollableState>(scrollable()).position.pixels;

  Text textWidget(WidgetTester tester) => tester.widget<Text>(
    find.descendant(of: find.byType(MarqueeText), matching: find.byType(Text)),
  );

  testWidgets('text that fits is a plain single line', (tester) async {
    await tester.pumpWidget(buildMarquee(text: 'ESPN', width: 200));

    expect(scrollable(), findsNothing);
    expect(textWidget(tester).maxLines, 1);
    expect(textWidget(tester).overflow, isNull);
  });

  testWidgets('an overflow is ellipsized while the row is not active', (
    tester,
  ) async {
    await tester.pumpWidget(buildMarquee(active: false));

    expect(scrollable(), findsNothing);
    expect(textWidget(tester).maxLines, 1);
    expect(textWidget(tester).overflow, TextOverflow.ellipsis);

    // Nothing moves even after the rest delay would have elapsed.
    await tester.pump(const Duration(seconds: 3));
    expect(scrollable(), findsNothing);
  });

  testWidgets('an active overflow scrolls after a rest, then returns', (
    tester,
  ) async {
    await tester.pumpWidget(buildMarquee());
    expect(offset(tester), 0);

    // Still at the start during the rest delay.
    await tester.pump(const Duration(milliseconds: 500));
    expect(offset(tester), 0);

    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(offset(tester), greaterThan(0));

    final end = tester
        .state<ScrollableState>(scrollable())
        .position
        .maxScrollExtent;
    // Read all the way to the end of the name.
    await tester.pump(const Duration(seconds: 20));
    expect(offset(tester), closeTo(end, 0.5));

    // Pause at the end, slide back, rest at the start.
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pump(const Duration(seconds: 1));
    expect(offset(tester), 0);
  });

  testWidgets('reduced motion keeps the ellipsis', (tester) async {
    await tester.pumpWidget(buildMarquee(disableAnimations: true));

    expect(scrollable(), findsNothing);
    expect(textWidget(tester).overflow, TextOverflow.ellipsis);

    await tester.pump(const Duration(seconds: 3));
    expect(scrollable(), findsNothing);
  });

  testWidgets('losing the cursor stops the loop and restores the ellipsis', (
    tester,
  ) async {
    await tester.pumpWidget(buildMarquee());
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 500));
    expect(offset(tester), greaterThan(0));

    await tester.pumpWidget(buildMarquee(active: false));
    await tester.pump();

    expect(scrollable(), findsNothing);
    expect(textWidget(tester).overflow, TextOverflow.ellipsis);
  });
}
