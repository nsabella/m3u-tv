import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/services/catalog_db/catalog_repository.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/view_settings_service.dart';
import 'package:m3u_tv/shared/media_sort.dart';

void main() {
  test('both recency options sort in SQL by the recency column', () {
    expect(
      catalogSortFor(MediaSortOption.recentlyAdded),
      CatalogSort.recentDesc,
    );
    expect(
      catalogSortFor(MediaSortOption.recentlyUpdated),
      CatalogSort.recentDesc,
    );
  });

  test('sortMediaItems orders favorites newest first, undated last', () {
    final items = [('Old', 100), ('Undated', null), ('New', 900)];

    for (final option in [
      MediaSortOption.recentlyAdded,
      MediaSortOption.recentlyUpdated,
    ]) {
      final sorted = sortMediaItems(
        items,
        option,
        nameOf: (item) => item.$1,
        ratingOf: (_) => null,
        yearOf: (_) => null,
        recencyOf: (item) => item.$2,
      );
      expect(sorted.map((item) => item.$1), ['New', 'Old', 'Undated']);
    }
  });

  test('title options sort in SQL by the natural name key', () {
    expect(catalogSortFor(MediaSortOption.titleAsc), CatalogSort.nameNatural);
    expect(
      catalogSortFor(MediaSortOption.titleDesc),
      CatalogSort.nameNaturalDesc,
    );
  });

  test('sortMediaItems orders favorites by title in natural order', () {
    final items = ['Zodiac', '10 Things', 'alien', '2 Fast'];

    List<String> sortedBy(MediaSortOption option) => sortMediaItems(
      items,
      option,
      nameOf: (item) => item,
      ratingOf: (_) => null,
      yearOf: (_) => null,
      recencyOf: (_) => null,
    );

    expect(sortedBy(MediaSortOption.titleAsc), [
      '2 Fast',
      '10 Things',
      'alien',
      'Zodiac',
    ]);
    expect(sortedBy(MediaSortOption.titleDesc), [
      'Zodiac',
      'alien',
      '10 Things',
      '2 Fast',
    ]);
    expect(items, ['Zodiac', '10 Things', 'alien', '2 Fast']);
  });

  test('persisted title values round-trip through fromValue', () {
    expect(MediaSortOption.fromValue('titleAsc'), MediaSortOption.titleAsc);
    expect(MediaSortOption.fromValue('titleDesc'), MediaSortOption.titleDesc);
  });

  test('persisted recency values round-trip through fromValue', () {
    expect(
      MediaSortOption.fromValue('recentlyAdded'),
      MediaSortOption.recentlyAdded,
    );
    expect(
      MediaSortOption.fromValue('recentlyUpdated'),
      MediaSortOption.recentlyUpdated,
    );
  });

  test('persisted trending values round-trip through fromValue', () {
    expect(
      MediaSortOption.fromValue('trendingToday'),
      MediaSortOption.trendingToday,
    );
    expect(
      MediaSortOption.fromValue('trendingWeek'),
      MediaSortOption.trendingWeek,
    );
  });

  test('rank sorts use the provider-order SQL mode with a chain', () {
    for (final option in [
      MediaSortOption.defaultOrder,
      MediaSortOption.trendingToday,
      MediaSortOption.trendingWeek,
    ]) {
      expect(catalogSortFor(option), CatalogSort.providerOrder);
    }
  });

  group('mediaRankChainFor (FORK)', () {
    final categories = [
      const Category(id: '900000001', name: 'Popular', dynamicSource: 'popular'),
      const Category(
        id: '900000002',
        name: 'Trending Today',
        dynamicSource: 'trending',
        dynamicTimeWindow: 'day',
      ),
      const Category(
        id: '900000003',
        name: 'Trending This Week',
        dynamicSource: 'trending',
        dynamicTimeWindow: 'week',
      ),
      const Category(id: '900000004', name: 'Netflix', dynamicSource: 'provider'),
    ];

    test('trending today chains day, then week, then popularity', () {
      expect(mediaRankChainFor(MediaSortOption.trendingToday, categories), [
        '900000002',
        '900000003',
        '900000001',
      ]);
    });

    test('trending week chains week, then popularity', () {
      expect(mediaRankChainFor(MediaSortOption.trendingWeek, categories), [
        '900000003',
        '900000001',
      ]);
    });

    test('default uses the selected dynamic tab, popularity on All, '
        'none elsewhere', () {
      expect(
        mediaRankChainFor(
          MediaSortOption.defaultOrder,
          categories,
          selectedCategoryId: '900000004',
        ),
        ['900000004'],
      );
      expect(
        mediaRankChainFor(MediaSortOption.defaultOrder, categories),
        ['900000001'],
      );
      expect(
        mediaRankChainFor(
          MediaSortOption.defaultOrder,
          categories,
          selectedCategoryId: '12',
        ),
        isEmpty,
      );
    });

    test('missing groups simply drop out of the chain', () {
      expect(
        mediaRankChainFor(MediaSortOption.trendingToday, const []),
        isEmpty,
      );
      expect(
        mediaRankChainFor(MediaSortOption.defaultOrder, const []),
        isEmpty,
      );
    });

    test('non-rank sorts have no chain', () {
      expect(
        mediaRankChainFor(MediaSortOption.titleAsc, categories),
        isEmpty,
      );
    });
  });

  test('sortMediaItems ranks favorites by the chain, unranked last', () {
    final items = [
      ('Trending Second', <String, int>{'900000002': 1, '900000001': 0}),
      ('Trending First', <String, int>{'900000002': 0}),
      ('Unranked', <String, int>{}),
      ('Popular First', <String, int>{'900000001': 0}),
    ];

    final sorted = sortMediaItems(
      items,
      MediaSortOption.trendingWeek,
      nameOf: (item) => item.$1,
      ratingOf: (_) => null,
      yearOf: (_) => null,
      recencyOf: (_) => null,
      ranksOf: (item) => item.$2,
      rankChain: const ['900000002', '900000001'],
    );

    expect(sorted.map((item) => item.$1), [
      'Trending First',
      'Trending Second',
      'Popular First',
      'Unranked',
    ]);
  });
}
