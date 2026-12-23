import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/dynamic_categories.dart';

Category _category(String id, String name) => Category(id: id, name: name);

void main() {
  group('visibleMediaCategories (FORK)', () {
    test('keeps only dynamic groups once any exist', () {
      final categories = [
        _category('10', '|EN| ACTION'),
        _category('900000029', 'Christmas'),
        _category('20', '|EN| COMEDY'),
        _category('900000003', 'Popular'),
      ];

      expect(visibleMediaCategories(categories).map((c) => c.name), [
        'Christmas',
        'Popular',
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
}
