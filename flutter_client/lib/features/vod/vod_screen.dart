import 'dart:async';

import 'package:dpad/dpad.dart';
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:m3u_tv/features/search/search_return.dart'; // FORK
import 'package:m3u_tv/l10n/app_localizations.dart';
import 'package:m3u_tv/navigation/route_names.dart';
import 'package:m3u_tv/providers/app_providers.dart';
import 'package:m3u_tv/services/catalog_db/catalog_codec.dart'
    show kCatalogKindVod;
import 'package:m3u_tv/services/catalog_db/catalog_repository.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/favorites_service.dart';
import 'package:m3u_tv/services/view_settings_service.dart';
import 'package:m3u_tv/shared/app_button.dart';
import 'package:m3u_tv/shared/app_loading_indicator.dart';
import 'package:m3u_tv/shared/catalog_window.dart';
import 'package:m3u_tv/shared/catalog_window_grid.dart';
import 'package:m3u_tv/shared/category_open_request.dart';
import 'package:m3u_tv/shared/duplicate_versions.dart'; // FORK
import 'package:m3u_tv/shared/formatters.dart';
import 'package:m3u_tv/shared/image_quality_scope.dart';
import 'package:m3u_tv/shared/media_browsing_widgets.dart';
import 'package:m3u_tv/shared/media_category_nav.dart';
import 'package:m3u_tv/shared/media_genre_filter.dart'; // FORK
import 'package:m3u_tv/shared/media_genres.dart'; // FORK
import 'package:m3u_tv/shared/media_sort.dart';
import 'package:m3u_tv/shared/media_sort_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// VOD (Movies) screen with category filtering and poster grid.
///
/// Mirrors the RN HomeScreen Movies row and MovieDetailsScreen behavior:
/// - All Movies + category tabs
/// - Grid layout with poster thumbnails and ratings
/// - Category filtering
///
/// Every tab except Favorites is a [CatalogWindowGrid] paged straight from
/// the SQLite catalog (`CatalogRepository`) - the screen never holds the
/// full VOD catalog in memory. Favorites is a bounded id-list lookup instead
/// (typically a handful of items), not worth a windowed query.
class VodScreen extends ConsumerStatefulWidget {
  const VodScreen({
    super.key,
    required this.onVodSelect,
    required this.useSidebarLayout,
    this.favoritesService,
    this.onSidebarActivate,
    this.onEntryFocusScopeReady,
  });

  final void Function(VodItem) onVodSelect;

  /// TV/desktop (`true`): search+category render as a vertical strip beside
  /// the grid. Mobile (`false`): stacked at the top with a Filter button.
  final bool useSidebarLayout;
  final FavoritesService? favoritesService;
  final VoidCallback? onSidebarActivate;

  /// TV/desktop only: forwarded to [MediaCategoryNav.onEntryFocusScopeReady]
  /// so AppShell can always re-enter this screen's strip first when the
  /// sidebar deactivates.
  final ValueChanged<FocusScopeNode>? onEntryFocusScopeReady;

  @override
  ConsumerState<VodScreen> createState() => _VodScreenState();
}

class _VodScreenState extends ConsumerState<VodScreen>
    with CategoryOpenRequestListener, SearchReturnRevealListener {
  static const double _minPosterCardWidth = 120;
  static const double _maxPosterCardWidth = 220;
  static const _kFavoritesCategoryId = '__FAVORITES__';

  static const _searchDebounce = Duration(milliseconds: 200);

  String? _selectedCategory;
  String _query = '';
  // Lags [_query] by up to one debounce; drives the actual filtering so fast
  // typing over a large catalog does not re-scan it on every keystroke.
  String _appliedQuery = '';
  Timer? _debounce;

  Set<int> _favoriteIds = {};
  MediaSortOption _sortOption = MediaSortOption.defaultOrder;
  bool _favoritesFirst = true;

  /// FORK: genres the grid is narrowed to (empty = unfiltered). Remembered
  /// like the sort option, under Filter Persistence.
  Set<String> _selectedGenres = const {};
  List<VodItem> _favoriteItems = const [];
  bool _favoritesLoadedOnce = false;

  Map<String, int> _categoryCounts = const {};
  List<Category>? _countsFetchedForCategories;
  int _countsFetchedForFavoritesCount = -1;

  final FocusScopeNode _gridFocusNode = FocusScopeNode();
  final GlobalKey<MediaCategoryNavState> _navKey =
      GlobalKey<MediaCategoryNavState>();

  // FORK: reveal-from-Search state (see features/search/search_return.dart).
  final ScrollController _gridScrollController = ScrollController();
  final FocusNode _revealFocusNode = FocusNode(debugLabel: 'vod-reveal');
  int? _revealIndex;
  int _revealGeneration = 0;
  int _gridColumnCount = 1;
  double _gridAvailableWidth = 0;

  late final CatalogRepository _repo = ref.read(catalogRepositoryProvider);
  late final CatalogWindow<VodItem> _window = CatalogWindow<VodItem>(
    fetchPage: (offset, limit) async => const <VodItem>[],
    fetchCount: () async => 0,
  );

  @override
  void initState() {
    super.initState();
    _sortOption = _initialSortOption();
    _favoritesFirst = _initialFavoritesFirst();
    // FORK: sync for the same reason as the sort option - the first window
    // configure must already apply the persisted filter.
    _selectedGenres = ref.read(viewSettingsServiceProvider).vodGenresSync;
    // Like Live TV and Home: pick up changes made elsewhere (a detail page,
    // a server sync) rather than only after this screen's own toggles.
    widget.favoritesService?.addListener(_onFavoritesChanged);
    unawaited(_loadFavorites());
    _reconfigureWindow();
    listenForCategoryRequests();
    listenForSearchReturnReveals();
  }

  @override
  String get categoryRoute => RouteNames.vod;

  // FORK: this screen answers Back-from-Search for movies.
  @override
  String get revealRoute => RouteNames.vod;

  /// Home's View all on a category row: that category, with no search
  /// narrowing it further.
  @override
  void openRequestedCategory(String categoryId) {
    if (isCategorySelectionGone(
      categoryId,
      ref.read(vodCategoriesProvider),
      favoritesId: _kFavoritesCategoryId,
    )) {
      return;
    }
    _debounce?.cancel();
    _query = '';
    _appliedQuery = '';
    _onCategorySelected(categoryId);
  }

  /// The sort to open with: the persisted VOD sort when the user has opted
  /// in via Settings -> View -> Filter Persistence, otherwise
  /// [MediaSortOption.defaultOrder]. Reads the sync getters rather than
  /// awaiting the async ones so the very first [_reconfigureWindow] call
  /// already uses the right sort - main.dart preloads both keys into the
  /// service's in-memory cache during bootstrap, so by the time any screen
  /// mounts these are warm. Awaiting here instead would mean the window
  /// reconfigures twice on every cold start (once at the default order,
  /// again once the persisted value resolved) with a visible reorder in
  /// between.
  MediaSortOption _initialSortOption() {
    return ref.read(viewSettingsServiceProvider).vodBrowseOrder.sort;
  }

  /// Favorites First's starting state: the persisted VOD choice under Filter
  /// Persistence, otherwise on. Sync for the same reason as
  /// [_initialSortOption].
  bool _initialFavoritesFirst() {
    return ref.read(viewSettingsServiceProvider).vodBrowseOrder.favoritesFirst;
  }

  @override
  void dispose() {
    widget.favoritesService?.removeListener(_onFavoritesChanged);
    _debounce?.cancel();
    _gridFocusNode.dispose();
    // FORK: reveal-from-Search resources.
    _gridScrollController.dispose();
    _revealFocusNode.dispose();
    _window.dispose();
    super.dispose();
  }

  void _reconfigureWindow() => unawaited(_configureWindow());

  Future<void> _configureWindow() {
    final category = _selectedCategory;
    final categoryId = (category == null || category.isEmpty) ? null : category;
    final search = _appliedQuery.trim().isEmpty ? null : _appliedQuery.trim();
    // FORK: genre filter (empty selection = unfiltered).
    final genres = _selectedGenres.isEmpty ? null : _selectedGenres;
    return _window.configure(
      fetchPage: (offset, limit) => _repo.pageActiveItems<VodItem>(
        kind: kCatalogKindVod,
        categoryId: categoryId,
        search: search,
        genres: genres,
        sort: catalogSortFor(_sortOption),
        // FORK: dynamic categories default to their TMDB popularity rank;
        // the Trending sorts use the trending lists, then Popular.
        dynamicRankCategoryIds: _dynamicRankCategoryIds(categoryId),
        favoritesFirst: _favoritesFirst ? _favoriteIds : const {},
        offset: offset,
        limit: limit,
      ),
      fetchCount: () => _repo.countActiveItems(
        kind: kCatalogKindVod,
        categoryId: categoryId,
        search: search,
        genres: genres,
      ),
    );
  }

  /// FORK: the dynamic-category rank chain that orders the grid. The default
  /// sort uses a dynamic tab's own rank, or the Popular group's on All, so
  /// the catalogue opens in TMDB popularity order with the titles that list
  /// doesn't rank (nulls last) following in provider order. Trending Today /
  /// This Week order by TMDB's trending lists, then Popular, then provider
  /// order. Any other tab (a provider group, Favorites) keeps provider order
  /// unless a trending sort is selected. Reads the unfiltered categories: the
  /// rank-only groups are hidden from the tabs but still supply the ranks.
  List<String> _dynamicRankCategoryIds(String? categoryId) => mediaRankChainFor(
    _sortOption,
    ref.read(vodAllCategoriesProvider),
    selectedCategoryId: categoryId,
  );

  void _onQueryChanged(String value) {
    setState(() => _query = value);
    _debounce?.cancel();
    if (value.trim().isEmpty) {
      _appliedQuery = '';
      _reconfigureWindow();
      return;
    }
    // Apply the first character of a fresh query immediately; only throttle
    // subsequent keystrokes while a filtered result is already on screen.
    if (_appliedQuery.isEmpty) {
      _appliedQuery = value;
      _reconfigureWindow();
      return;
    }
    _debounce = Timer(_searchDebounce, () {
      if (mounted && value != _appliedQuery) {
        setState(() => _appliedQuery = value);
        _reconfigureWindow();
      }
    });
  }

  /// A catalog load replaced the rows under the window (a refresh, or a
  /// switch to another playlist): re-read them, falling back to All when the
  /// selected category is not in the new catalog.
  void _onCatalogReloaded(List<Category>? previous, List<Category> next) {
    if (identical(previous, next)) return;
    if (isCategorySelectionGone(
      _selectedCategory,
      next,
      favoritesId: _kFavoritesCategoryId,
    )) {
      setState(() => _selectedCategory = null);
      _reconfigureWindow();
    } else {
      unawaited(_window.refresh());
    }
  }

  void _onCategorySelected(String id) {
    setState(() => _selectedCategory = id);
    if (id != _kFavoritesCategoryId) _reconfigureWindow();
  }

  // FORK: Back on the Search screen returns here with the watched movie
  // highlighted in its group (see features/search/search_return.dart).
  @override
  void revealSearchReturn(SearchReturnTarget target) {
    if (target is! VodSearchReturn) return;
    unawaited(_revealMovie(target.vodId));
  }

  Future<void> _revealMovie(int vodId) async {
    final generation = ++_revealGeneration;
    final item = await _repo.activeItemById<VodItem>(
      kind: kCatalogKindVod,
      id: vodId,
    );
    if (!mounted || generation != _revealGeneration || item == null) return;
    // The grid order is computed with the favorites set, so read it first
    // when the initial load hasn't landed yet.
    if (!_favoritesLoadedOnce) await _loadFavorites();
    if (!mounted || generation != _revealGeneration) return;

    _debounce?.cancel();
    final categoryId = revealCategoryIdFor(
      primaryId: item.categoryId,
      otherIds: item.categoryIds,
      categories: ref.read(vodCategoriesProvider),
    );
    setState(() {
      _query = '';
      _appliedQuery = '';
      _selectedCategory = categoryId ?? '';
    });
    await _configureWindow();
    if (!mounted || generation != _revealGeneration) return;

    final ids = await _repo.activeIdsInOrder(
      kind: kCatalogKindVod,
      categoryId: categoryId,
      genres: _selectedGenres.isEmpty ? null : _selectedGenres, // FORK
      sort: catalogSortFor(_sortOption),
      dynamicRankCategoryIds: _dynamicRankCategoryIds(categoryId),
      favoritesFirst: _favoritesFirst ? _favoriteIds : const <int>{},
    );
    if (!mounted || generation != _revealGeneration) return;
    var index = ids.indexOf(item.id);
    // FORK: the watched copy may not be the visible face of its duplicate
    // group - reveal that group's representative instead.
    if (index < 0 && item.duplicateKey != null) {
      final representativeId = await _repo.activeDuplicateRepresentativeId(
        kind: kCatalogKindVod,
        duplicateKey: item.duplicateKey!,
        categoryId: categoryId,
        genres: _selectedGenres.isEmpty ? null : _selectedGenres,
      );
      if (representativeId != null) index = ids.indexOf(representativeId);
    }
    if (!mounted || generation != _revealGeneration) return;
    if (index < 0) return;

    setState(() => _revealIndex = index);
    final loaded = await awaitCatalogRow(_window, index);
    if (!mounted || generation != _revealGeneration || !loaded) return;
    await _jumpGridToRow(index);
    if (!mounted || generation != _revealGeneration) return;
    _focusRevealedCard();
  }

  /// Scrolls the poster grid so the row holding [index] is at the top. The
  /// focused card's own Dpad autoScroll then fine-tunes what is visible.
  Future<void> _jumpGridToRow(int index) async {
    // The grid may not be laid out yet on the frame the navigation lands.
    for (var attempt = 0; attempt < 8; attempt++) {
      if (_gridScrollController.hasClients) break;
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
    }
    if (!_gridScrollController.hasClients || _gridAvailableWidth <= 0) return;
    final position = _gridScrollController.position;
    final offset = catalogGridRowOffset(
      index: index,
      crossAxisCount: _gridColumnCount,
      availableWidth: _gridAvailableWidth,
    );
    position.jumpTo(offset.clamp(0.0, position.maxScrollExtent));
  }

  /// Focuses the target card once the jump has built it (it may land a frame
  /// or two after the scroll).
  void _focusRevealedCard({int attempt = 0}) {
    if (!mounted) return;
    if (_revealFocusNode.context != null) {
      _revealFocusNode.requestFocus();
      return;
    }
    if (attempt >= 8) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusRevealedCard(attempt: attempt + 1);
    });
  }

  void _onFavoritesChanged() => unawaited(_loadFavorites());

  Future<void> _loadFavorites() async {
    final service = widget.favoritesService;
    if (service == null) {
      if (mounted) setState(() => _favoritesLoadedOnce = true);
      return;
    }
    final ids = await service.all();
    final items = ids.isEmpty
        ? const <VodItem>[]
        : await _repo.activeItemsByIds<VodItem>(
            kind: kCatalogKindVod,
            ids: ids,
          );
    if (!mounted) return;
    final orderChanged = !setEquals(ids, _favoriteIds);
    // The Favorites tab only shows while there are favorites, so leave it
    // when the last one goes (or another playlist has none).
    final leaveFavoritesTab =
        ids.isEmpty && _selectedCategory == _kFavoritesCategoryId;
    setState(() {
      _favoriteIds = ids;
      _favoriteItems = items;
      _favoritesLoadedOnce = true;
      if (leaveFavoritesTab) _selectedCategory = null;
    });
    if (leaveFavoritesTab) {
      _reconfigureWindow();
    } else if (_favoritesFirst && orderChanged) {
      // Also covers the first load: the grid doesn't wait on the favorites
      // read, so the favorites move up in place once it resolves.
      unawaited(_window.refresh());
    }
  }

  /// Applies [_sortOption] to the (already category/query-filtered)
  /// favorites list - see [sortMediaItems].
  List<VodItem> _sortedFavorites(List<VodItem> items) => sortMediaItems(
    items,
    _sortOption,
    nameOf: (item) => item.name,
    ratingOf: (item) => item.rating,
    yearOf: (item) => int.tryParse(item.year ?? ''),
    recencyOf: (item) => item.addedAt,
    // FORK: the Trending sorts rank this list the same way as the SQL tabs.
    ranksOf: (item) => item.dynamicPositions,
    rankChain: mediaRankChainFor(
      _sortOption,
      ref.read(vodAllCategoriesProvider),
    ),
  );

  /// Refreshes tab-count labels (total / favorites / per-category) when the
  /// category list changes (a fresh catalog load) or the favorites count
  /// changes. Cheap: one unfiltered count plus one query per category,
  /// versus scanning the whole catalog in Dart.
  void _ensureCounts(List<Category> categories) {
    if (identical(categories, _countsFetchedForCategories) &&
        _favoriteIds.length == _countsFetchedForFavoritesCount) {
      return;
    }
    _countsFetchedForCategories = categories;
    _countsFetchedForFavoritesCount = _favoriteIds.length;
    final favoritesSnapshotCount = _favoriteIds.length;
    unawaited(_computeCounts(categories, favoritesSnapshotCount));
  }

  Future<void> _computeCounts(
    List<Category> categories,
    int favoritesCount,
  ) async {
    final total = await _repo.countActiveItems(kind: kCatalogKindVod);
    final perCategory = await _repo.activeCategoryCounts(
      kind: kCatalogKindVod,
      categoryIds: categories.map((c) => c.id).toList(growable: false),
    );
    if (!mounted) return;
    setState(() {
      _categoryCounts = {
        '': total,
        if (favoritesCount > 0) _kFavoritesCategoryId: favoritesCount,
        ...perCategory,
      };
    });
  }

  List<CategoryTabData> _tabs(List<Category> categories) {
    final l = AppLocalizations.of(context);
    return [
      CategoryTabData(id: '', name: l.vodAllMovies),
      if (_favoriteIds.isNotEmpty)
        CategoryTabData(id: _kFavoritesCategoryId, name: l.liveTvFavorites),
      ...categories.map((c) => CategoryTabData(id: c.id, name: c.name)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isBootstrapping = ref.watch(isBootstrappingProvider);
    final isConfigured = ref.watch(isConfiguredProvider);
    final categories = ref.watch(vodCategoriesProvider);
    ref.listen<List<Category>>(vodCategoriesProvider, _onCatalogReloaded);

    if (isBootstrapping) {
      return const Scaffold(body: Center(child: AppLoadingIndicator()));
    }

    if (!isConfigured) {
      return Scaffold(
        body: Center(
          child: Text(
            AppLocalizations.of(context).appNotConfigured,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
      );
    }

    _ensureCounts(categories);
    final isFavoritesTab = _selectedCategory == _kFavoritesCategoryId;
    final l = AppLocalizations.of(context);
    final nav = MediaCategoryNav(
      key: _navKey,
      useSidebarLayout: widget.useSidebarLayout,
      query: _query,
      onQueryChanged: _onQueryChanged,
      searchHint: l.vodSearchHint,
      tabs: _tabs(categories),
      selectedId: _selectedCategory ?? '',
      onSelected: _onCategorySelected,
      filterButtonLabel: l.mediaCategoryFilterButton,
      filterScreenTitle: l.mediaCategoryFilterScreenTitle,
      categoryCounts: _categoryCounts,
      onSidebarActivate: widget.onSidebarActivate,
      gridFocusScopeNode: _gridFocusNode,
      memoryKeyPrefix: 'vod',
      onEntryFocusScopeReady: widget.onEntryFocusScopeReady,
      leading: widget.useSidebarLayout
          ? _buildFilterButtons(context)
          : _buildSortButton(context, compact: true),
      // FORK: phones get the genre filter as its own action so the three
      // buttons share the row as equal thirds.
      extraActions: widget.useSidebarLayout
          ? const <Widget>[]
          : [_buildGenreButton(context, compact: true)],
    );
    final content = Expanded(
      child: isFavoritesTab
          ? _buildFavoritesContent()
          : _buildWindowedContent(_window),
    );

    return Scaffold(
      body: widget.useSidebarLayout
          ? Row(children: [nav, content])
          : Column(children: [nav, content]),
    );
  }

  Widget _buildFavoritesContent() {
    if (!_favoritesLoadedOnce) {
      return const Center(child: AppLoadingIndicator());
    }
    // FORK: the genre filter narrows Favorites too (in memory - it is a
    // bounded lookup, not a windowed query).
    final items = _selectedGenres.isEmpty
        ? _favoriteItems
        : [
            for (final item in _favoriteItems)
              if (matchesSelectedGenres(item.genre, _selectedGenres)) item,
          ];
    if (items.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context).homeNoMovies,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      );
    }
    return _buildGrid(_sortedFavorites(items));
  }

  Widget _buildGrid(List<VodItem> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth =
            constraints.maxWidth - MediaBrowsingMetrics.contentPadding * 2;
        final columnCount = _posterColumnCount(
          availableWidth,
          FontSizeScope.scaleOf(context),
        );
        // FORK: reveal-from-Search row math.
        _gridColumnCount = columnCount;
        _gridAvailableWidth = availableWidth;

        return FocusScope(
          node: _gridFocusNode,
          child: DpadRegion(
            memoryKey: 'vod/grid',
            horizontalEdge: DpadEdgeBehavior.stop,
            onEdge: (direction) {
              if (direction != TraversalDirection.left) return;
              if (widget.useSidebarLayout) {
                _navKey.currentState?.requestFocus();
              } else {
                widget.onSidebarActivate?.call();
              }
            },
            child: ScrollbarGridView(
              controller: _gridScrollController, // FORK: reveal-from-Search
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columnCount,
                childAspectRatio: 0.6,
                mainAxisSpacing: MediaBrowsingMetrics.itemGap,
                crossAxisSpacing: MediaBrowsingMetrics.itemGap,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) => _vodCard(
                items[index],
                autofocus: index == 0,
                focusNode: index == _revealIndex ? _revealFocusNode : null,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _vodCard(
    VodItem item, {
    required bool autofocus,
    FocusNode? focusNode,
  }) => MediaPreviewCard(
    posterStyle: true,
    keepAlive: false,
    autofocus: autofocus,
    focusNode: focusNode,
    item: MediaPreviewItem(
      // FORK: prefix-free title; the raw provider name lives in the picker.
      title: displayTitle(name: item.name, cleanTitle: item.cleanTitle),
      imageUrl: item.logoUrl,
      subtitle: item.year,
      ratingLabel: item.rating == null ? null : formatRating(item.rating!),
      // FORK: how many provider copies this entry stands for.
      overlayBadges: [
        if ((item.duplicateCount ?? 0) > 1)
          AppLocalizations.of(context).mediaVersionsCount(item.duplicateCount!),
      ],
      fallbackIcon: Icons.movie,
      isFavorite: _favoriteIds.contains(item.id),
      onTap: () => widget.onVodSelect(item),
      onLongTap: widget.favoritesService == null
          ? null
          : () async {
              await widget.favoritesService!.toggle(item.id);
              await _loadFavorites();
            },
    ),
  );

  /// Windowed grid: same layout/focus wiring as [_buildGrid], but driven by
  /// [window] (paged from SQLite) instead of an in-memory list, and only
  /// [CatalogWindowGrid.lookAheadRows] worth of items are ever materialized
  /// into [VodItem]s/widgets at once, regardless of catalog size.
  Widget _buildWindowedContent(CatalogWindow<VodItem> window) {
    return AnimatedBuilder(
      animation: window,
      builder: (context, _) {
        if (!window.hasLoadedOnce && window.error == null) {
          return const Center(child: AppLoadingIndicator());
        }
        // A database that never opens must not strand the user on a spinner
        // forever.
        if (window.error != null && !window.hasLoadedOnce) {
          return Center(
            child: Text(
              AppLocalizations.of(context).vodLoadFailed,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          );
        }
        if (window.totalCount == 0) {
          return Center(
            child: Text(
              AppLocalizations.of(context).homeNoMovies,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          );
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth =
                constraints.maxWidth - MediaBrowsingMetrics.contentPadding * 2;
            final columnCount = _posterColumnCount(
              availableWidth,
              FontSizeScope.scaleOf(context),
            );
            // FORK: reveal-from-Search row math.
            _gridColumnCount = columnCount;
            _gridAvailableWidth = availableWidth;
            return FocusScope(
              node: _gridFocusNode,
              child: DpadRegion(
                memoryKey: 'vod/grid',
                horizontalEdge: DpadEdgeBehavior.stop,
                onEdge: (direction) {
                  if (direction != TraversalDirection.left) return;
                  if (widget.useSidebarLayout) {
                    _navKey.currentState?.requestFocus();
                  } else {
                    widget.onSidebarActivate?.call();
                  }
                },
                child: CatalogWindowGrid<VodItem>(
                  window: window,
                  crossAxisCount: columnCount,
                  scrollController: _gridScrollController, // FORK
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columnCount,
                    childAspectRatio: 0.6,
                    mainAxisSpacing: MediaBrowsingMetrics.itemGap,
                    crossAxisSpacing: MediaBrowsingMetrics.itemGap,
                  ),
                  itemBuilder: (context, index, item) => _vodCard(
                    item,
                    autofocus: index == 0,
                    focusNode: index == _revealIndex ? _revealFocusNode : null,
                  ),
                  placeholderBuilder: (context, index) =>
                      const CatalogGridPlaceholder(),
                ),
              ),
            );
          },
        );
      },
    );
  }

  int _posterColumnCount(double availableWidth, double scale) {
    final maxCardWidth = _maxPosterCardWidth * scale;
    final minCardWidth = _minPosterCardWidth * scale;
    final minimumColumns =
        ((availableWidth + MediaBrowsingMetrics.itemGap) /
                (maxCardWidth + MediaBrowsingMetrics.itemGap))
            .ceil();
    final maximumColumns =
        ((availableWidth + MediaBrowsingMetrics.itemGap) /
                (minCardWidth + MediaBrowsingMetrics.itemGap))
            .floor();
    return minimumColumns.clamp(1, maximumColumns.clamp(1, 100));
  }

  /// Rendered as [MediaCategoryNav.leading] on TV/desktop - alongside the
  /// vertical category list - so sorting (and the FORK genre filter) is
  /// discoverable and one press away, instead of hidden behind a
  /// press-and-hold on a category chip that visually suggested a per-category
  /// action it wasn't. Both labels double as status indicators - see
  /// [mediaSortButtonLabel] and [mediaGenresButtonLabel]. Phones get the two
  /// buttons as separate [MediaCategoryNav] actions instead (see [build]), so
  /// Sort, Filter and Genres share the action row as equal thirds.
  Widget _buildFilterButtons(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      _buildSortButton(context, compact: false),
      const SizedBox(height: MediaBrowsingMetrics.chipGap),
      _buildGenreButton(context, compact: false),
    ],
  );

  /// [compact] only on phones: the TV/desktop sidebar keeps the standard
  /// button size.
  Widget _buildSortButton(BuildContext context, {required bool compact}) {
    final l = AppLocalizations.of(context);
    return AppButton(
      icon: Icons.sort,
      label: mediaSortButtonLabel(l, _sortOption),
      // Always in a width-bounded slot: the sidebar column, or one third of
      // the phone action row.
      shrinkLabel: true,
      compact: compact,
      onPressed: () => _showSortMenu(context),
    );
  }

  /// FORK: the Genres filter button (see [mediaGenresButtonLabel]).
  Widget _buildGenreButton(BuildContext context, {required bool compact}) {
    final l = AppLocalizations.of(context);
    return AppButton(
      icon: Icons.local_offer,
      label: mediaGenresButtonLabel(l, _selectedGenres.length),
      shrinkLabel: true,
      compact: compact,
      onPressed: () => _showGenreMenu(context),
    );
  }

  /// Opens the shared "Sort By" modal. Reads [ViewSettingsService
  /// .rememberMediaSort] fresh on each open so a change to the Settings
  /// toggle in another tab is honored on next open, then applies the user's
  /// selection (or no-op on dismiss): always updates the local
  /// [_sortOption]/[_favoritesFirst]; only writes back to the service when
  /// persistence is currently on.
  Future<void> _showSortMenu(BuildContext context) async {
    final service = ref.read(viewSettingsServiceProvider);
    final remember = await service.rememberMediaSort();
    if (!mounted || !context.mounted) return;

    var favoritesFirst = _favoritesFirst;
    final selected = await showMediaSortDialog(
      context,
      title: AppLocalizations.of(context).vodSortDialogTitle,
      current: _sortOption,
      recentOption: MediaSortOption.recentlyAdded,
      favoritesFirst: favoritesFirst,
      // Applied once the dialog closes rather than per flip: reloading the
      // grid behind the open dialog rebuilds its autofocus card, which can
      // pull focus out from under the dialog.
      onFavoritesFirstChanged: (value) => favoritesFirst = value,
    );

    if (!mounted) return;
    final favoritesFirstChanged = favoritesFirst != _favoritesFirst;
    if (selected == null && !favoritesFirstChanged) return;
    setState(() {
      _sortOption = selected ?? _sortOption;
      _favoritesFirst = favoritesFirst;
    });
    _reconfigureWindow();
    service.setVodBrowseOrder((
      sort: _sortOption,
      favoritesFirst: _favoritesFirst,
    ));
    if (!remember) return;
    if (selected != null) unawaited(service.setVodSortOption(selected));
    if (favoritesFirstChanged) {
      unawaited(service.setVodFavoritesFirst(favoritesFirst));
    }
  }

  /// FORK: opens the "Genres" multi-select modal. The list is read fresh from
  /// the catalog's genre facets on each open, so it always matches what the
  /// grid can show. The selection is applied once the dialog closes (same
  /// focus reason as the sort modal), and only persisted while Filter
  /// Persistence is on - [ViewSettingsService.setVodGenres] enforces that.
  Future<void> _showGenreMenu(BuildContext context) async {
    final service = ref.read(viewSettingsServiceProvider);
    final genres = await _repo.genres(
      sourceKey: _repo.shownSource,
      kind: kCatalogKindVod,
    );
    if (!mounted || !context.mounted) return;
    final selected = await showMediaGenreFilterDialog(
      context,
      title: AppLocalizations.of(context).vodGenresDialogTitle,
      genres: genres,
      selected: _selectedGenres,
    );
    if (!mounted || selected == null || setEquals(selected, _selectedGenres)) {
      return;
    }
    setState(() => _selectedGenres = selected);
    _reconfigureWindow();
    unawaited(service.setVodGenres(selected));
  }
}
