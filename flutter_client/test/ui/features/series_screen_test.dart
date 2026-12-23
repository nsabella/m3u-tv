import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/features/search/search_return.dart';
import 'package:m3u_tv/features/series/series_screen.dart';
import 'package:m3u_tv/l10n/app_localizations.dart';
import 'package:m3u_tv/providers/app_providers.dart';
import 'package:m3u_tv/services/catalog_db/catalog_codec.dart';
import 'package:m3u_tv/services/catalog_db/catalog_database.dart';
import 'package:m3u_tv/services/catalog_db/catalog_repository.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/favorites_service.dart';
import 'package:m3u_tv/services/view_settings_service.dart';
import 'package:m3u_tv/shared/dpad_ink_well.dart';
import 'package:material_ui/material_ui.dart';

/// Builds a fresh in-memory catalog repository populated with [seriesList].
/// Opening the database needs `tester.runAsync` (real drift I/O doesn't
/// resolve under flutter_test's default fakeAsync zone); once it's open,
/// query pumps back in the normal zone resolve fine via plain
/// `pumpAndSettle`.
Future<CatalogRepository> _buildRepo(
  WidgetTester tester,
  List<Series> seriesList,
) async {
  final repo = await tester.runAsync(() async {
    final db = CatalogDatabase.memory();
    addTearDown(db.close);
    final repo = CatalogRepository(db);
    await repo.replaceItems(
      sourceKey: CatalogRepository.defaultSource,
      kind: kCatalogKindSeries,
      items: seriesList,
    );
    return repo;
  });
  return repo!;
}

void main() {
  // See vod_screen_test.dart: a real poster/cover URL can drive
  // flutter_cache_manager into a real path_provider call once any
  // tester.runAsync bridge has run in this test file, which otherwise throws
  // MissingPluginException (sometimes attributed to a later test).
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => Directory.systemTemp.path,
        );
  });

  group('SeriesScreen', () {
    late List<Series> testSeriesList;
    late List<Category> testCategories;

    setUp(() {
      testSeriesList = [
        const Series(
          id: 1,
          name: 'Breaking Bad',
          coverUrl: 'http://example.com/bb.jpg',
          categoryId: '30',
          rating: 4.8,
        ),
        const Series(
          id: 2,
          name: 'Stranger Things',
          coverUrl: 'http://example.com/st.jpg',
          categoryId: '31',
          rating: 4.2,
        ),
      ];
      testCategories = [
        const Category(id: '30', name: 'Thriller'),
        const Category(id: '31', name: 'Sci-Fi'),
      ];
    });

    testWidgets('renders series grid with names', (tester) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      expect(find.text('Breaking Bad'), findsOneWidget);
      expect(find.text('Stranger Things'), findsOneWidget);
    });

    group('Back from Search', () {
      ProviderContainer container(WidgetTester tester) =>
          ProviderScope.containerOf(tester.element(find.byType(SeriesScreen)));

      bool cardHasFocus(WidgetTester tester, String name) {
        final card = find.ancestor(
          of: find.text(name),
          matching: find.byType(DpadInkWell),
        );
        return tester.widget<DpadInkWell>(card).focusNode?.hasFocus ?? false;
      }

      testWidgets('reveals the watched series in its group', (tester) async {
        final repo = await _buildRepo(tester, testSeriesList);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: testCategories),
        );
        await tester.pumpAndSettle();
        expect(find.text('Breaking Bad'), findsOneWidget);

        container(tester).read(searchReturnRevealProvider.notifier).state =
            const SeriesSearchReturn(2);
        await tester.pumpAndSettle();

        // Stranger Things is in Sci-Fi (31).
        expect(find.text('Stranger Things'), findsOneWidget);
        expect(find.text('Breaking Bad'), findsNothing);
        expect(cardHasFocus(tester, 'Stranger Things'), isTrue);
        expect(container(tester).read(searchReturnRevealProvider), isNull);
      });

      testWidgets('falls back to All when the group is gone', (tester) async {
        final repo = await _buildRepo(tester, testSeriesList);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: const <Category>[]),
        );
        await tester.pumpAndSettle();

        container(tester).read(searchReturnRevealProvider.notifier).state =
            const SeriesSearchReturn(2);
        await tester.pumpAndSettle();

        expect(find.text('Breaking Bad'), findsOneWidget);
        expect(find.text('Stranger Things'), findsOneWidget);
      });

      testWidgets('pending on mount is applied', (tester) async {
        final repo = await _buildRepo(tester, testSeriesList);
        await tester.pumpWidget(
          _TestApp(
            catalogRepository: repo,
            categories: testCategories,
            revealRequest: const SeriesSearchReturn(2),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Stranger Things'), findsOneWidget);
        expect(find.text('Breaking Bad'), findsNothing);
        expect(cardHasFocus(tester, 'Stranger Things'), isTrue);
        expect(container(tester).read(searchReturnRevealProvider), isNull);
      });

      testWidgets("ignores another screen's request", (tester) async {
        final repo = await _buildRepo(tester, testSeriesList);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: testCategories),
        );
        await tester.pumpAndSettle();

        container(tester).read(searchReturnRevealProvider.notifier).state =
            const VodSearchReturn(1);
        await tester.pumpAndSettle();

        expect(find.text('Breaking Bad'), findsOneWidget);
        expect(find.text('Stranger Things'), findsOneWidget);
        expect(
          container(tester).read(searchReturnRevealProvider),
          isA<VodSearchReturn>(),
        );
      });
    });

    testWidgets(
      'a catalog reload shows the new series and drops a missing category',
      (tester) async {
        // No cover URLs: rendering one under tester.runAsync reaches the
        // real image cache, which is not set up in tests.
        final repo = await _buildRepo(tester, const <Series>[
          Series(id: 1, name: 'Breaking Bad', categoryId: '30'),
          Series(id: 2, name: 'Stranger Things', categoryId: '31'),
        ]);
        final categoriesState = StateProvider<List<Category>>(
          (_) => testCategories,
        );
        await tester.pumpWidget(
          _TestApp(
            catalogRepository: repo,
            categories: testCategories,
            categoriesState: categoriesState,
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Thriller'));
        await tester.pumpAndSettle();
        expect(find.text('Breaking Bad'), findsOneWidget);

        await tester.runAsync(
          () => repo.replaceItems(
            sourceKey: CatalogRepository.defaultSource,
            kind: kCatalogKindSeries,
            items: const <Series>[
              Series(id: 9, name: 'The Expanse', categoryId: '50'),
            ],
          ),
        );
        ProviderScope.containerOf(
          tester.element(find.byType(SeriesScreen)),
        ).read(categoriesState.notifier).state = const <Category>[
          Category(id: '50', name: 'Space'),
        ];
        await tester.pump();
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();

        expect(find.text('The Expanse'), findsOneWidget);
        expect(find.text('Breaking Bad'), findsNothing);
        expect(find.text('Thriller'), findsNothing);
      },
    );

    testWidgets('the Favorites tab is left once it has nothing in it', (
      tester,
    ) async {
      Future<void> settleCatalog() async {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();
      }

      final repo = await _buildRepo(tester, const <Series>[
        Series(id: 1, name: 'Breaking Bad', categoryId: '30'),
        Series(id: 2, name: 'Stranger Things', categoryId: '31'),
      ]);
      final favorites = FavoritesService(memory: <String, Object?>{});
      await favorites.add(1);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: testCategories,
          favoritesService: favorites,
        ),
      );
      await settleCatalog();
      await tester.tap(find.text('★ Favorites'));
      await settleCatalog();
      expect(find.text('Stranger Things'), findsNothing);

      // The last favorite goes (or a switch lands on a playlist with none).
      await favorites.toggle(1);
      await settleCatalog();

      expect(find.text('★ Favorites'), findsNothing);
      expect(find.text('Stranger Things'), findsOneWidget);
    });

    testWidgets('renders All Series and category tabs', (tester) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      expect(find.text('All Series'), findsOneWidget);
      expect(find.text('Thriller'), findsOneWidget);
      expect(find.text('Sci-Fi'), findsOneWidget);
    });

    testWidgets('large desktop grids keep series cards comfortably sized', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final manySeries = List<Series>.generate(
        40,
        (index) => Series(
          id: index,
          name: 'Desktop Series $index',
          coverUrl: 'http://example.com/$index.jpg',
          categoryId: '30',
        ),
      );
      final repo = await _buildRepo(tester, manySeries);

      for (final viewport in [
        const Size(1440, 900),
        const Size(1920, 1080),
        const Size(2560, 1440),
      ]) {
        tester.view.physicalSize = viewport;
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: testCategories),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        final firstSeriesCard = find.ancestor(
          of: find.text('Desktop Series 0'),
          matching: find.byType(DpadInkWell),
        );
        expect(firstSeriesCard, findsOneWidget);
        expect(tester.getSize(firstSeriesCard).width, lessThanOrEqualTo(220));
      }
    });

    testWidgets('tapping category tab filters series', (tester) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Thriller'));
      await tester.pumpAndSettle();

      expect(find.text('Breaking Bad'), findsOneWidget);
      expect(find.text('Stranger Things'), findsNothing);
    });

    testWidgets(
      'dynamic category tab filters series by overlapping category_ids',
      (tester) async {
        // See the matching VodScreen test — dynamic TMDB categories overlap
        // the regular category, carried via categoryIds.
        final seriesList = [
          const Series(
            id: 1,
            name: 'Breaking Bad',
            categoryId: '30',
            categoryIds: ['30', '900000002'],
          ),
          const Series(id: 2, name: 'Firefly', categoryId: '30'),
        ];
        final categories = [
          const Category(id: '900000002', name: 'Trending Shows'),
          const Category(id: '30', name: 'Thriller'),
        ];
        final repo = await _buildRepo(tester, seriesList);

        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: categories),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Trending Shows'));
        await tester.pumpAndSettle();

        expect(find.text('Breaking Bad'), findsOneWidget);
        expect(find.text('Firefly'), findsNothing);
      },
    );

    testWidgets(
      "All Series uses the Popular group's rank as its popularity order",
      (tester) async {
        final repo = (await tester.runAsync(() async {
          final db = CatalogDatabase.memory();
          addTearDown(db.close);
          final repo = _RecordingCatalogRepository(db);
          await repo.replaceItems(
            sourceKey: CatalogRepository.defaultSource,
            kind: kCatalogKindSeries,
            items: const [
              Series(
                id: 1,
                name: 'Rank Two',
                categoryId: '30',
                dynamicPositions: {'900000005': 2},
              ),
              Series(
                id: 2,
                name: 'Rank Zero',
                categoryId: '30',
                dynamicPositions: {'900000005': 0},
              ),
              Series(id: 3, name: 'Unranked', categoryId: '30'),
            ],
          );
          return repo;
        }))!;
        final categories = [
          const Category(
            id: '900000005',
            name: 'Popular',
            dynamicSource: 'popular',
          ),
          const Category(id: '30', name: 'Thriller'),
        ];

        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: categories),
        );
        await tester.pumpAndSettle();

        // The All tab (no category filter) still asks for the Popular rank,
        // so the grid opens popularity-first instead of in provider order.
        expect(repo.dynamicRankCategoryIds, isNotEmpty);
        expect(
          repo.dynamicRankCategoryIds.every(
            (ids) => ids.length == 1 && ids.single == '900000005',
          ),
          isTrue,
        );
        expect(find.text('Rank Zero'), findsOneWidget);
        expect(find.text('Unranked'), findsOneWidget);
      },
    );

    testWidgets('All Series keeps provider order without a Popular group', (
      tester,
    ) async {
      final repo = (await tester.runAsync(() async {
        final db = CatalogDatabase.memory();
        addTearDown(db.close);
        final repo = _RecordingCatalogRepository(db);
        await repo.replaceItems(
          sourceKey: CatalogRepository.defaultSource,
          kind: kCatalogKindSeries,
          items: const [Series(id: 1, name: 'Only Series', categoryId: '30')],
        );
        return repo;
      }))!;
      final categories = [
        const Category(
          id: '900000002',
          name: 'Netflix',
          dynamicSource: 'provider',
        ),
        const Category(id: '30', name: 'Thriller'),
      ];

      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: categories),
      );
      await tester.pumpAndSettle();

      expect(repo.dynamicRankCategoryIds, isNotEmpty);
      expect(repo.dynamicRankCategoryIds.every((ids) => ids.isEmpty), isTrue);
    });

    testWidgets('shows not configured message when not connected', (
      tester,
    ) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: testCategories,
          isConfigured: false,
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Please connect to your service in Settings'),
        findsOneWidget,
      );
    });

    testWidgets('category bar and series grid expose scrollbars', (
      tester,
    ) async {
      final manyCategories = List<Category>.generate(
        16,
        (index) => Category(id: '$index', name: 'Category $index'),
      );
      final repo = await _buildRepo(tester, testSeriesList);

      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: manyCategories),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Scrollbar), findsWidgets);
    });

    testWidgets('inline search filters series case-insensitively', (
      tester,
    ) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'stranger');
      await tester.pumpAndSettle();

      expect(find.text('Stranger Things'), findsOneWidget);
      expect(find.text('Breaking Bad'), findsNothing);
    });

    testWidgets('inline search composes with category filter', (tester) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Thriller'));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'bad');
      await tester.pumpAndSettle();

      expect(find.text('Breaking Bad'), findsOneWidget);
      expect(find.text('Stranger Things'), findsNothing);
    });

    testWidgets('tapping series triggers onSeriesSelect callback', (
      tester,
    ) async {
      Series? selectedSeries;
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: testCategories,
          onSeriesSelect: (series) => selectedSeries = series,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Breaking Bad'));
      await tester.pumpAndSettle();

      expect(selectedSeries, isNotNull);
      expect(selectedSeries!.id, 1);
    });

    testWidgets('shows rating when available', (tester) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: testCategories),
      );
      await tester.pumpAndSettle();

      expect(find.text('★ 4.8'), findsOneWidget);
    });

    testWidgets(
      'mobile layout shows a Filter button instead of category chips, '
      'and selecting a category filters the grid',
      (tester) async {
        final repo = await _buildRepo(tester, testSeriesList);
        await tester.pumpWidget(
          _TestApp(
            catalogRepository: repo,
            categories: testCategories,
            useSidebarLayout: false,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Filter'), findsOneWidget);

        await tester.tap(find.text('Filter'));
        await tester.pumpAndSettle();

        final categoryTab = testCategories.first;
        await tester.tap(find.text(categoryTab.name));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('mobile layout renders a Sort button next to Filter', (
      tester,
    ) async {
      final repo = await _buildRepo(tester, testSeriesList);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: testCategories,
          useSidebarLayout: false,
        ),
      );
      await tester.pumpAndSettle();

      // Sort + Genres row, then the category Filter button.
      expect(find.text('Genres'), findsOneWidget);
      expect(find.text('Filter'), findsOneWidget);
      expect(find.text('Sort'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.sort));
      await tester.pumpAndSettle();

      expect(find.text('Sort Series By'), findsOneWidget);
    });
  });

  // ---------------------------------------------------------------------
  // Series sort via the dedicated "Sort" button (mirrors VodScreen's sort
  // test group).
  //
  // All four items are in the same category so the category filter is a
  // no-op and any reorder is purely the sort step. The default (server)
  // order is AAAA → BBBB → CCCC → DDDD; ratingDesc produces
  // AAAA → DDDD → BBBB → CCCC (unrated sinks last).
  // ---------------------------------------------------------------------
  group('SeriesScreen sort', () {
    late List<Series> sortItems;
    late List<Category> sortCategories;

    setUp(() {
      sortItems = const [
        Series(
          id: 1,
          name: 'AAAA Highest',
          categoryId: '20',
          rating: 9,
          year: '2020',
        ),
        Series(
          id: 2,
          name: 'BBBB Mid',
          categoryId: '20',
          rating: 7,
          year: '1999',
        ),
        Series(id: 3, name: 'CCCC Unrated', categoryId: '20'),
        Series(
          id: 4,
          name: 'DDDD Third',
          categoryId: '20',
          rating: 8,
          year: '2010',
        ),
      ];
      sortCategories = const [Category(id: '20', name: 'Action')];
    });

    List<String> gridTitles(WidgetTester tester) {
      const knownNames = {
        'AAAA Highest',
        'BBBB Mid',
        'CCCC Unrated',
        'DDDD Third',
      };
      return tester
          .widgetList<Text>(find.byType(Text))
          .where((text) => text.data != null && knownNames.contains(text.data))
          .map((text) => text.data!)
          .toList();
    }

    testWidgets(
      'tapping Sort opens the sort menu with Default, Rating, Close',
      (tester) async {
        final repo = await _buildRepo(tester, sortItems);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: sortCategories),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.sort));
        await tester.pumpAndSettle();

        expect(find.text('Sort Series By'), findsOneWidget);
        expect(find.text('Popular (Default)'), findsOneWidget);
        expect(find.text('Rating'), findsOneWidget);
        expect(find.text('Recently Updated'), findsOneWidget);
        expect(find.text('Recently Added'), findsNothing);
        expect(find.text('Close'), findsOneWidget);
      },
    );

    testWidgets(
      'selecting Rating re-sorts the grid descending by rating, unrated last',
      (tester) async {
        final repo = await _buildRepo(tester, sortItems);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: sortCategories),
        );
        await tester.pumpAndSettle();

        expect(gridTitles(tester), [
          'AAAA Highest',
          'BBBB Mid',
          'CCCC Unrated',
          'DDDD Third',
        ]);

        await tester.tap(find.byIcon(Icons.sort));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Rating'));
        await tester.pumpAndSettle();

        expect(gridTitles(tester), [
          'AAAA Highest',
          'DDDD Third',
          'BBBB Mid',
          'CCCC Unrated',
        ]);
      },
    );

    testWidgets(
      'sorting VOD and Series independently does not cross-contaminate',
      (tester) async {
        final service = ViewSettingsService();
        await service.setRememberMediaSort(true);
        await service.setVodSortOption(MediaSortOption.ratingDesc);

        final repo = await _buildRepo(tester, sortItems);
        await tester.pumpWidget(
          _TestApp(
            catalogRepository: repo,
            categories: sortCategories,
            viewSettingsService: service,
          ),
        );
        await tester.pumpAndSettle();

        // Series was never sorted - only VOD's persisted sort was set - so
        // it should still open at the default server order.
        expect(gridTitles(tester), [
          'AAAA Highest',
          'BBBB Mid',
          'CCCC Unrated',
          'DDDD Third',
        ]);
        expect(await service.seriesSortOption(), MediaSortOption.defaultOrder);
      },
    );

    testWidgets(
      'with rememberMediaSort true, the persisted Series sort is restored on restart',
      (tester) async {
        final service = ViewSettingsService();
        await service.setRememberMediaSort(true);
        await service.setSeriesSortOption(MediaSortOption.ratingDesc);

        final repo = await _buildRepo(tester, sortItems);
        await tester.pumpWidget(
          _TestApp(
            catalogRepository: repo,
            categories: sortCategories,
            viewSettingsService: service,
          ),
        );
        await tester.pumpAndSettle();

        expect(gridTitles(tester), [
          'AAAA Highest',
          'DDDD Third',
          'BBBB Mid',
          'CCCC Unrated',
        ]);
      },
    );

    testWidgets(
      'selecting Oldest First sorts series by release date ascending, unknown last',
      (tester) async {
        final repo = await _buildRepo(tester, sortItems);
        await tester.pumpWidget(
          _TestApp(catalogRepository: repo, categories: sortCategories),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.sort));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Oldest First'));
        await tester.pumpAndSettle();

        expect(gridTitles(tester), [
          'BBBB Mid', // 1999
          'DDDD Third', // 2010
          'AAAA Highest', // 2020
          'CCCC Unrated', // no year - last, not first
        ]);
      },
    );
  });

  group('SeriesScreen favorites first', () {
    const seriesList = [
      Series(id: 1, name: 'AAAA First', categoryId: '30'),
      Series(id: 2, name: 'BBBB Second', categoryId: '30'),
      Series(id: 3, name: 'CCCC Third', categoryId: '30'),
    ];
    const categories = [Category(id: '30', name: 'Thriller')];

    List<String> gridTitles(WidgetTester tester) {
      final knownNames = seriesList.map((series) => series.name).toSet();
      return tester
          .widgetList<Text>(find.byType(Text))
          .where((text) => knownNames.contains(text.data))
          .map((text) => text.data!)
          .toList();
    }

    testWidgets('is on by default and switches off independently of VOD', (
      tester,
    ) async {
      final favorites = FavoritesService();
      await favorites.add(3);
      final service = ViewSettingsService();
      await service.setRememberMediaSort(true);
      final repo = await _buildRepo(tester, seriesList);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: categories,
          favoritesService: favorites,
          viewSettingsService: service,
        ),
      );
      await tester.pumpAndSettle();

      expect(gridTitles(tester), ['CCCC Third', 'AAAA First', 'BBBB Second']);

      await tester.tap(find.byIcon(Icons.sort));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Favorites First'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(gridTitles(tester), ['AAAA First', 'BBBB Second', 'CCCC Third']);
      expect(await service.seriesFavoritesFirst(), isFalse);
      expect(await service.vodFavoritesFirst(), isTrue);
    });
  });

  group('SeriesScreen genre filter (FORK)', () {
    const items = [
      Series(
        id: 1,
        name: 'Drama Show',
        categoryId: '30',
        genre: 'Drama',
      ),
      Series(
        id: 2,
        name: 'Comedy Show',
        categoryId: '30',
        genre: 'Comedy',
      ),
      Series(
        id: 3,
        name: 'Both Show',
        categoryId: '30',
        genre: 'Drama, Comedy',
      ),
    ];
    const categories = [Category(id: '30', name: 'Shows')];

    Future<void> openGenres(
      WidgetTester tester, {
      String label = 'Genres',
    }) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    testWidgets('the dialog narrows the grid and Clear All restores it', (
      tester,
    ) async {
      final repo = await _buildRepo(tester, items);
      await tester.pumpWidget(
        _TestApp(catalogRepository: repo, categories: categories),
      );
      await tester.pumpAndSettle();

      await openGenres(tester);
      await tester.tap(find.text('Comedy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(find.text('Comedy Show'), findsOneWidget);
      expect(find.text('Both Show'), findsOneWidget);
      expect(find.text('Drama Show'), findsNothing);

      await openGenres(tester, label: 'Genres (1)');
      await tester.tap(find.text('Clear All'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(find.text('Drama Show'), findsOneWidget);
      expect(find.text('Comedy Show'), findsOneWidget);
      expect(find.text('Both Show'), findsOneWidget);
    });

    testWidgets('the filter is remembered under Filter Persistence', (
      tester,
    ) async {
      final memory = <String, Object?>{
        ViewSettingsService.rememberMediaSortKey: true,
      };
      final repo = await _buildRepo(tester, items);
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: categories,
          viewSettingsService: ViewSettingsService(memory: memory),
        ),
      );
      await tester.pumpAndSettle();

      await openGenres(tester);
      await tester.tap(find.text('Drama'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      expect(memory[ViewSettingsService.seriesGenresKey], 'Drama');
    });

    testWidgets('the Favorites tab honors the genre filter', (tester) async {
      final repo = await _buildRepo(tester, items);
      final favorites = FavoritesService(memory: <String, Object?>{});
      await favorites.add(1); // Drama Show
      await favorites.add(2); // Comedy Show
      await tester.pumpWidget(
        _TestApp(
          catalogRepository: repo,
          categories: categories,
          favoritesService: favorites,
        ),
      );
      await tester.pumpAndSettle();

      await openGenres(tester);
      await tester.tap(find.text('Comedy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('★ Favorites'));
      await tester.pumpAndSettle();

      expect(find.text('Comedy Show'), findsOneWidget);
      expect(find.text('Drama Show'), findsNothing);
    });
  });
}

/// Records the rank category each page request asks the SQL ordering to use,
/// so a test can assert which dynamic group's popularity order a tab applies.
class _RecordingCatalogRepository extends CatalogRepository {
  // The base constructor's parameter is private (`_db`), so no name matches.
  // ignore: matching_super_parameters
  _RecordingCatalogRepository(super.db);

  final List<List<String>> dynamicRankCategoryIds = [];

  @override
  Future<List<T>> pageActiveItems<T>({
    required String kind,
    String? categoryId,
    String? search,
    Set<int>? ids,
    Set<String>? genres,
    CatalogSort sort = CatalogSort.providerOrder,
    List<String> dynamicRankCategoryIds = const [],
    Set<int> favoritesFirst = const {},
    required int offset,
    required int limit,
  }) {
    this.dynamicRankCategoryIds.add(dynamicRankCategoryIds);
    return super.pageActiveItems<T>(
      kind: kind,
      categoryId: categoryId,
      search: search,
      ids: ids,
      genres: genres,
      sort: sort,
      dynamicRankCategoryIds: dynamicRankCategoryIds,
      favoritesFirst: favoritesFirst,
      offset: offset,
      limit: limit,
    );
  }
}

class _TestApp extends StatelessWidget {
  const _TestApp({
    required this.catalogRepository,
    required this.categories,
    this.isConfigured = true,
    this.useSidebarLayout = true,
    this.onSeriesSelect,
    this.viewSettingsService,
    this.favoritesService,
    this.categoriesState,
    this.revealRequest,
  });

  final CatalogRepository catalogRepository;
  final List<Category> categories;
  final bool isConfigured;
  final bool useSidebarLayout;
  final void Function(Series)? onSeriesSelect;
  final ViewSettingsService? viewSettingsService;
  final FavoritesService? favoritesService;

  /// When set, the categories come from here, so a test can swap them while
  /// the screen stays mounted (a catalog reload).
  final StateProvider<List<Category>>? categoriesState;

  /// A Back-from-Search reveal already pending when the screen is built.
  final SearchReturnTarget? revealRequest;

  @override
  Widget build(BuildContext context) {
    final service = viewSettingsService ?? ViewSettingsService();
    return ProviderScope(
      overrides: [
        isBootstrappingProvider.overrideWith((_) => false),
        isConfiguredProvider.overrideWith((_) => isConfigured),
        // FORK: the screen reads the unfiltered list for its rank chain; the
        // tests provide the visible list, so expose the same list as raw too.
        seriesAllCategoriesProvider.overrideWith(
          (ref) => categoriesState == null
              ? categories
              : ref.watch(categoriesState!),
        ),
        seriesCategoriesProvider.overrideWith(
          (ref) => categoriesState == null
              ? categories
              : ref.watch(categoriesState!),
        ),
        catalogRepositoryProvider.overrideWith((_) => catalogRepository),
        viewSettingsServiceProvider.overrideWith((_) => service),
        if (revealRequest != null)
          searchReturnRevealProvider.overrideWith((_) => revealRequest),
      ],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData.dark(useMaterial3: true),
        home: SeriesScreen(
          useSidebarLayout: useSidebarLayout,
          onSeriesSelect: onSeriesSelect ?? (_) {},
          favoritesService: favoritesService,
        ),
      ),
    );
  }
}
