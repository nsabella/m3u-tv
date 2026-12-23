import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/dynamic_categories.dart';

Category _category(
  String id,
  String name, {
  String? source,
  String? window,
  bool dvr = false,
}) => Category(
  id: id,
  name: name,
  dynamicSource: source,
  dynamicTimeWindow: window,
  dvr: dvr,
);

void main() {
  group('visibleMediaCategories (FORK)', () {
    test('keeps browsable dynamic groups and hides the rank-only ones', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        _category('900000029', 'Christmas'),
        _category('900000003', 'Popular', source: 'popular'),
        _category(
          '900000031',
          'Trending Today',
          source: 'trending',
          window: 'day',
        ),
        _category(
          '900000032',
          'Trending This Week',
          source: 'trending',
          window: 'week',
        ),
        _category('900000004', 'Netflix', source: 'provider'),
        _category('271', 'DVR Recordings', dvr: true),
      ];

      expect(visibleMediaCategories(categories).map((c) => c.name), [
        'Christmas',
        'Netflix',
        'DVR Recordings',
      ]);
    });

    test('does not fall back to provider groups when only rank-only '
        'dynamic groups exist', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        _category('900000003', 'Popular', source: 'popular'),
      ];

      expect(visibleMediaCategories(categories), isEmpty);
    });

    test('keeps the DVR category when every dynamic group is rank-only', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        _category('900000003', 'Popular', source: 'popular'),
        _category('271', 'DVR Recordings', dvr: true),
      ];

      expect(visibleMediaCategories(categories).map((c) => c.name), [
        'DVR Recordings',
      ]);
    });

    test('returns the list unchanged when there is no dynamic group', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        _category('20', '|EN| COMEDY'),
      ];

      expect(visibleMediaCategories(categories), categories);
    });

    test('an empty list stays empty', () {
      expect(visibleMediaCategories(const []), isEmpty);
    });
  });

  test('isDynamicCategoryId recognizes the offset boundary', () {
    expect(isDynamicCategoryId('900000000'), isTrue);
    expect(isDynamicCategoryId('899999999'), isFalse);
    expect(isDynamicCategoryId('abc'), isFalse);
    expect(isDynamicCategoryId(null), isFalse);
  });

  group('popularDynamicCategoryId (FORK)', () {
    test('finds the popular group by its source, not its name', () {
      final categories = [
        _category('900000001', 'Christmas'),
        const Category(
          id: '900000003',
          name: 'Popular',
          dynamicSource: 'popular',
        ),
        const Category(
          id: '900000004',
          name: 'Netflix',
          dynamicSource: 'provider',
        ),
      ];

      expect(popularDynamicCategoryId(categories), '900000003');
    });

    test('ignores a popular source outside the dynamic id range', () {
      const categories = [
        Category(id: '20', name: 'Popular', dynamicSource: 'popular'),
      ];

      expect(popularDynamicCategoryId(categories), isNull);
    });

    test('null when the playlist has no popular group', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        const Category(
          id: '900000001',
          name: 'Christmas',
          dynamicSource: 'tmdb_keyword',
        ),
      ];

      expect(popularDynamicCategoryId(categories), isNull);
      expect(popularDynamicCategoryId(const []), isNull);
    });
  });

  group('trendingDynamicCategoryId (FORK)', () {
    final categories = [
      _category('900000031', 'Trending Today', source: 'trending', window: 'day'),
      _category(
        '900000032',
        'Trending This Week',
        source: 'trending',
        window: 'week',
      ),
      _category('900000003', 'Popular', source: 'popular'),
    ];

    test('finds each trending group by its TMDB window', () {
      expect(trendingDynamicCategoryId(categories, 'day'), '900000031');
      expect(trendingDynamicCategoryId(categories, 'week'), '900000032');
    });

    test('a trending group without a window counts as week', () {
      final noWindow = [
        _category('900000040', 'Trending', source: 'trending'),
      ];

      expect(trendingDynamicCategoryId(noWindow, 'week'), '900000040');
      expect(trendingDynamicCategoryId(noWindow, 'day'), isNull);
    });

    test('ignores a trending source outside the dynamic id range', () {
      final regular = [
        _category('20', 'Trending', source: 'trending', window: 'week'),
      ];

      expect(trendingDynamicCategoryId(regular, 'week'), isNull);
    });

    test('null when the playlist has no trending group', () {
      expect(trendingDynamicCategoryId(const [], 'week'), isNull);
    });
  });
}
