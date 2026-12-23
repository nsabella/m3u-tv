import 'package:m3u_tv/l10n/app_localizations.dart';
import 'package:m3u_tv/services/catalog_db/catalog_repository.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/services/dynamic_categories.dart';
import 'package:m3u_tv/services/view_settings_service.dart';
import 'package:m3u_tv/shared/natural_sort.dart';

/// Maps a persisted/UI [MediaSortOption] to the [CatalogSort] the windowed
/// SQL query should order by. Kept separate from [MediaSortOption] itself
/// because the two enums serve different layers - [MediaSortOption] is the
/// UI/persistence-facing choice, [CatalogSort] is what the repository can
/// express in SQL - and a future UI-only option (e.g. an "A-Z" alias for the
/// provider order) shouldn't have to grow a matching SQL case.
///
/// FORK: the three rank-based options (the default, Trending Today, Trending
/// This Week) all use [CatalogSort.providerOrder]; the difference between them
/// is the dynamic-category rank chain passed alongside it (see
/// [mediaRankChainFor]), not a separate SQL mode.
CatalogSort catalogSortFor(MediaSortOption option) => switch (option) {
  MediaSortOption.defaultOrder ||
  MediaSortOption.trendingToday ||
  MediaSortOption.trendingWeek => CatalogSort.providerOrder,
  MediaSortOption.ratingDesc => CatalogSort.ratingDesc,
  MediaSortOption.releaseDateDesc => CatalogSort.yearDesc,
  MediaSortOption.releaseDateAsc => CatalogSort.yearAsc,
  MediaSortOption.recentlyAdded ||
  MediaSortOption.recentlyUpdated => CatalogSort.recentDesc,
  MediaSortOption.titleAsc => CatalogSort.nameNatural,
  MediaSortOption.titleDesc => CatalogSort.nameNaturalDesc,
};

/// The sort button's label: generic "Sort" at the default order (matching
/// the static "Filter" button beside it), otherwise the active option's own
/// name so the button doubles as a status indicator.
String mediaSortButtonLabel(AppLocalizations l, MediaSortOption option) =>
    switch (option) {
      MediaSortOption.defaultOrder => l.mediaCategorySortButton,
      MediaSortOption.ratingDesc => l.mediaSortRating,
      MediaSortOption.releaseDateDesc => l.mediaSortReleaseDateNewest,
      MediaSortOption.releaseDateAsc => l.mediaSortReleaseDateOldest,
      MediaSortOption.recentlyAdded => l.mediaSortRecentlyAdded,
      MediaSortOption.recentlyUpdated => l.mediaSortRecentlyUpdated,
      MediaSortOption.titleAsc => l.mediaSortTitleAsc,
      MediaSortOption.titleDesc => l.mediaSortTitleDesc,
      MediaSortOption.trendingToday => l.mediaSortTrendingToday,
      MediaSortOption.trendingWeek => l.mediaSortTrendingWeek,
    };

/// FORK: the dynamic-category rank chain a [MediaSortOption] orders by, most
/// specific first; the repository orders by each id in turn (unranked rows
/// last) and finally by provider order.
///
/// [categories] must be the unfiltered category list - [visibleMediaCategories]
/// hides the rank-only tabs, but their ranks still drive the sorts.
///
/// - Trending Today: daily trending rank, then weekly, then Popular.
/// - Trending This Week: weekly trending rank, then Popular.
/// - Default: the selected dynamic category's own rank, or Popular on All,
///   or no rank for a provider group / Favorites (the previous behavior).
List<String> mediaRankChainFor(
  MediaSortOption option,
  List<Category> categories, {
  String? selectedCategoryId,
}) {
  final popular = popularDynamicCategoryId(categories);
  switch (option) {
    case MediaSortOption.trendingToday:
      return [
        ?trendingDynamicCategoryId(categories, 'day'),
        ?trendingDynamicCategoryId(categories, 'week'),
        ?popular,
      ];
    case MediaSortOption.trendingWeek:
      return [?trendingDynamicCategoryId(categories, 'week'), ?popular];
    case MediaSortOption.defaultOrder:
      if (isDynamicCategoryId(selectedCategoryId)) {
        return [selectedCategoryId!];
      }
      return selectedCategoryId == null ? [?popular] : const [];
    case MediaSortOption.ratingDesc ||
        MediaSortOption.releaseDateDesc ||
        MediaSortOption.releaseDateAsc ||
        MediaSortOption.recentlyAdded ||
        MediaSortOption.recentlyUpdated ||
        MediaSortOption.titleAsc ||
        MediaSortOption.titleDesc:
      return const [];
  }
}

/// Sorts a small, fully-materialized list (e.g. a Favorites tab) per
/// [option]. The windowed catalog tabs sort in SQL via
/// [CatalogRepository.pageActiveItems]/[catalogSortFor] instead - this is
/// only for lists too small to be worth a windowed query.
///
/// [nameOf]/[ratingOf]/[yearOf]/[recencyOf] extract the comparison fields from [T] (`VodItem` and
/// `Series` share no common interface for these, so callers supply the
/// accessors rather than this being generic over a shared base type).
List<T> sortMediaItems<T>(
  List<T> items,
  MediaSortOption option, {
  required String Function(T item) nameOf,
  required double? Function(T item) ratingOf,
  required int? Function(T item) yearOf,
  required int? Function(T item) recencyOf,
  Map<String, int> Function(T item)? ranksOf,
  List<String> rankChain = const [],
}) {
  if (option == MediaSortOption.defaultOrder) return items;
  final list = items.toList(growable: false);
  switch (option) {
    case MediaSortOption.defaultOrder:
      break;
    case MediaSortOption.ratingDesc:
      // Unrated items sink below every rated one - keeps the grid visually
      // anchored on the best-rated titles and treats missing data as "less
      // informative" rather than "zero stars".
      list.sort((a, b) => (ratingOf(b) ?? -1).compareTo(ratingOf(a) ?? -1));
    case MediaSortOption.releaseDateDesc:
      // Same sink-unknowns-to-the-bottom treatment as ratingDesc, applied to
      // year instead.
      list.sort((a, b) => (yearOf(b) ?? -1).compareTo(yearOf(a) ?? -1));
    case MediaSortOption.releaseDateAsc:
      // Oldest first, but unknown years still sink last rather than
      // sorting first as the smallest possible value would - "unknown" is
      // not the same claim as "oldest".
      list.sort((a, b) {
        final ay = yearOf(a);
        final by = yearOf(b);
        if (ay == null) return by == null ? 0 : 1;
        if (by == null) return -1;
        return ay.compareTo(by);
      });
    case MediaSortOption.recentlyAdded || MediaSortOption.recentlyUpdated:
      list.sort((a, b) => (recencyOf(b) ?? -1).compareTo(recencyOf(a) ?? -1));
    case MediaSortOption.titleAsc:
      sortByNatural(list, nameOf);
    case MediaSortOption.titleDesc:
      sortByNatural(list, nameOf, descending: true);
    case MediaSortOption.trendingToday || MediaSortOption.trendingWeek:
      // FORK: rank the in-memory list (the Favorites tab) the same way the
      // SQL path does: each chain id in turn, unranked items last, then the
      // list's own order. The indexed wrapper keeps that final order stable
      // (Dart's sort is not stable).
      if (ranksOf == null || rankChain.isEmpty) break;
      final indexed = [
        for (var i = 0; i < list.length; i++) (i, list[i]),
      ]..sort((a, b) {
          final byRank = _compareRanks(ranksOf(a.$2), ranksOf(b.$2), rankChain);
          return byRank != 0 ? byRank : a.$1.compareTo(b.$1);
        });
      return [for (final entry in indexed) entry.$2];
  }
  return list;
}

/// FORK: lexicographic comparison of two `dynamic_positions` maps over
/// [rankChain]. A missing rank loses to a present one at the same level, and
/// equal ranks fall through to the next level.
int _compareRanks(
  Map<String, int> a,
  Map<String, int> b,
  List<String> rankChain,
) {
  for (final categoryId in rankChain) {
    final rankA = a[categoryId];
    final rankB = b[categoryId];
    if (rankA == null && rankB == null) continue;
    if (rankA == null) return 1;
    if (rankB == null) return -1;
    if (rankA != rankB) return rankA.compareTo(rankB);
  }
  return 0;
}
