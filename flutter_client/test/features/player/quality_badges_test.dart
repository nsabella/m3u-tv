// FORK: TiviMate-style quality badge helpers — formatting tests.

import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/features/player/quality_badges.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('resolutionTier', () {
    test('buckets by detected height', () {
      expect(resolutionTier(479), 'SD');
      expect(resolutionTier(480), 'SD');
      expect(resolutionTier(719), 'SD');
      expect(resolutionTier(720), 'HD');
      expect(resolutionTier(1079), 'HD');
      expect(resolutionTier(1080), 'FHD');
      expect(resolutionTier(1439), 'FHD');
      expect(resolutionTier(1440), '4K');
      expect(resolutionTier(2160), '4K');
    });

    test('null/non-positive heights yield no badge', () {
      expect(resolutionTier(null), isNull);
      expect(resolutionTier(0), isNull);
      expect(resolutionTier(-1080), isNull);
    });
  });

  group('exactResolutionText', () {
    test('formats detected dimensions', () {
      expect(exactResolutionText(1920, 1080), '1920×1080');
      expect(exactResolutionText(3840, 2160), '3840×2160');
    });

    test('null or non-positive dimensions yield no badge', () {
      expect(exactResolutionText(null, 1080), isNull);
      expect(exactResolutionText(1920, null), isNull);
      expect(exactResolutionText(0, 1080), isNull);
      expect(exactResolutionText(1920, 0), isNull);
    });
  });

  group('fpsText', () {
    test('formats the detected framerate rounded to an integer', () {
      expect(fpsText(25), '25 FPS');
      expect(fpsText(23.976), '24 FPS');
      expect(fpsText(29.97), '30 FPS');
      expect(fpsText(59.94), '60 FPS');
    });

    test('null or non-positive framerates yield no badge', () {
      expect(fpsText(null), isNull);
      expect(fpsText(0), isNull);
      expect(fpsText(-25), isNull);
    });
  });

  group('audioLayoutText', () {
    test('maps detected channel counts to layouts', () {
      expect(audioLayoutText(1), 'Mono');
      expect(audioLayoutText(2), 'Stereo');
      expect(audioLayoutText(6), '5.1');
      expect(audioLayoutText(8), '7.1');
    });

    test('other counts fall back to an N.0-style label', () {
      expect(audioLayoutText(3), '3.0');
      expect(audioLayoutText(4), '4.0');
    });

    test('null or non-positive counts yield no badge', () {
      expect(audioLayoutText(null), isNull);
      expect(audioLayoutText(0), isNull);
      expect(audioLayoutText(-6), isNull);
    });
  });

  group('QualityBadgeRow', () {
    testWidgets('renders only the non-null labels', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: QualityBadgeRow(badges: ['FHD', null, '25 FPS', '5.1']),
        ),
      );
      expect(find.text('FHD'), findsOneWidget);
      expect(find.text('25 FPS'), findsOneWidget);
      expect(find.text('5.1'), findsOneWidget);
    });

    testWidgets('collapses when no label is available', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: QualityBadgeRow(badges: [null, null])),
      );
      expect(find.byType(Wrap), findsNothing);
    });
  });
}
