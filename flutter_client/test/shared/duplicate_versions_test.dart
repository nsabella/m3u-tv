import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/shared/duplicate_versions.dart';

void main() {
  group('isEnglishVariant', () {
    test('matches the EN provider prefixes', () {
      expect(isEnglishVariant('EN - Spider-Man: Brand New Day (2026)'), isTrue);
      expect(isEnglishVariant('EN- Foo'), isTrue);
      expect(isEnglishVariant('en - lowercase'), isTrue);
    });

    test('does not match titles that merely start with En', () {
      expect(isEnglishVariant('En attendant Bojangles'), isFalse);
      expect(isEnglishVariant('SC - Spider-Man'), isFalse);
      expect(isEnglishVariant('4K-EN - Foo'), isFalse);
    });
  });

  group('qualityTier', () {
    test('ranks 4K, FHD, HD, unlabeled, SD/CAM', () {
      expect(qualityTier('SC-4K - Movie'), 0);
      expect(qualityTier('EN - Movie 4K'), 0);
      expect(qualityTier('SC - Movie FHD'), 1);
      expect(qualityTier('SC - Movie 1080p'), 1);
      expect(qualityTier('SC - Movie HD'), 2);
      expect(qualityTier('SC - Movie'), 3);
      expect(qualityTier('SD/CAM - Movie'), 4);
      expect(qualityTier('SC - Movie CAM'), 4);
    });

    test('does not read HD out of HDTV-like words', () {
      expect(qualityTier('Movie HDTV'), 3);
    });
  });

  group('variantPreference', () {
    test('puts English copies first, then the best quality', () {
      final ranked = [
        'SC - Movie (2020)',
        'SC-4K - Movie (2020)',
        'EN - Movie (2020)',
      ]..sort((a, b) => variantPreference(a).compareTo(variantPreference(b)));

      expect(ranked, [
        'EN - Movie (2020)',
        'SC-4K - Movie (2020)',
        'SC - Movie (2020)',
      ]);
    });
  });

  group('displayTitle', () {
    test("prefers the editor's clean title", () {
      expect(
        displayTitle(
          name: 'SC-4K - Spider-Man: Brand New Day (2026)',
          cleanTitle: 'Spider-Man: Brand New Day (2026)',
        ),
        'Spider-Man: Brand New Day (2026)',
      );
    });

    test('falls back to the raw name when there is no clean title', () {
      expect(displayTitle(name: 'DVR - Something'), 'DVR - Something');
      expect(displayTitle(name: 'Raw', cleanTitle: '   '), 'Raw');
    });
  });

  group('variantLabel', () {
    test('extracts the provider prefix the clean title stripped', () {
      expect(
        variantLabel(
          name: 'SC-4K - Spider-Man: Brand New Day (2026)',
          cleanTitle: 'Spider-Man: Brand New Day (2026)',
        ),
        'SC-4K',
      );
      expect(
        variantLabel(name: 'EN - Foo (2020)', cleanTitle: 'Foo (2020)'),
        'EN',
      );
    });

    test('returns null when there is no prefix', () {
      expect(variantLabel(name: 'Foo (2020)', cleanTitle: 'Foo (2020)'), isNull);
      expect(variantLabel(name: 'Foo (2020)'), isNull);
      expect(variantLabel(name: 'DVR - Foo'), isNull);
    });
  });
}
