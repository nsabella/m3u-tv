// FORK: unit tests for the Back-from-Search helpers (see
// lib/features/search/search_return.dart).
import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/features/search/search_return.dart';
import 'package:m3u_tv/navigation/route_names.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/shared/catalog_window.dart';
import 'package:m3u_tv/shared/media_browsing_widgets.dart';

void main() {
  group('mainRouteForSearchReturn', () {
    const channel = Channel(id: 1, name: 'BBC One', streamUrl: '');

    test('maps each target to the screen that reveals it', () {
      expect(mainRouteForSearchReturn(const LiveSearchReturn(channel)),
          RouteNames.liveTv);
      expect(
        mainRouteForSearchReturn(const VodSearchReturn(7)),
        RouteNames.vod,
      );
      expect(
        mainRouteForSearchReturn(const SeriesSearchReturn(9)),
        RouteNames.series,
      );
    });
  });

  group('revealCategoryIdFor', () {
    const news = Category(id: '10', name: 'News');
    const sports = Category(id: '12', name: 'Sports');

    test('uses the primary group when it is a tab', () {
      expect(
        revealCategoryIdFor(
          primaryId: '12',
          categories: const [news, sports],
        ),
        '12',
      );
    });

    test('falls through to another group the item is also in', () {
      expect(
        revealCategoryIdFor(
          primaryId: '99',
          otherIds: const ['12', '10'],
          categories: const [news, sports],
        ),
        '12',
      );
    });

    test('null (All) when no group is a known tab', () {
      expect(
        revealCategoryIdFor(
          primaryId: '99',
          otherIds: const ['98'],
          categories: const [news, sports],
        ),
        isNull,
      );
      expect(revealCategoryIdFor(categories: const []), isNull);
    });
  });

  group('catalogGridRowOffset', () {
    test('first row sits below the grid padding', () {
      expect(
        catalogGridRowOffset(index: 0, crossAxisCount: 4, availableWidth: 1000),
        0,
      );
      expect(
        catalogGridRowOffset(index: 3, crossAxisCount: 4, availableWidth: 1000),
        MediaBrowsingMetrics.contentPadding,
      );
    });

    test('later rows are one row extent apart', () {
      const gap = MediaBrowsingMetrics.itemGap;
      const padding = MediaBrowsingMetrics.contentPadding;
      const availableWidth = 1000.0;
      const columns = 4;
      const cellWidth = (availableWidth - gap * (columns - 1)) / columns;
      const rowExtent = cellWidth / 0.6 + gap;
      expect(
        catalogGridRowOffset(
          index: 9,
          crossAxisCount: columns,
          availableWidth: availableWidth,
        ),
        closeTo(padding + 2 * rowExtent, 0.001),
      );
    });

    test('degenerate geometry stays at the top', () {
      expect(
        catalogGridRowOffset(index: 5, crossAxisCount: 0, availableWidth: 100),
        0,
      );
      expect(
        catalogGridRowOffset(index: 5, crossAxisCount: 4, availableWidth: 0),
        0,
      );
    });
  });

  group('awaitCatalogRow', () {
    test('loads the page holding the row', () async {
      final window = CatalogWindow<int>(
        pageSize: 10,
        fetchPage: (offset, limit) async =>
            [for (var i = 0; i < limit; i++) offset + i],
        fetchCount: () async => 100,
      );
      addTearDown(window.dispose);
      await window.load();

      expect(await awaitCatalogRow(window, 25), isTrue);
      expect(window.itemAt(25), 25);
    });

    test('false when the row never resolves', () async {
      final window = CatalogWindow<int>(
        pageSize: 10,
        fetchPage: (offset, limit) async => const <int>[],
        fetchCount: () async => 100,
      );
      addTearDown(window.dispose);
      await window.load();

      expect(
        await awaitCatalogRow(
          window,
          25,
          timeout: const Duration(milliseconds: 10),
        ),
        isFalse,
      );
    });

    test('false for a negative index', () async {
      final window = CatalogWindow<int>(
        fetchPage: (offset, limit) async => const <int>[],
        fetchCount: () async => 0,
      );
      addTearDown(window.dispose);

      expect(await awaitCatalogRow(window, -1), isFalse);
    });
  });
}
