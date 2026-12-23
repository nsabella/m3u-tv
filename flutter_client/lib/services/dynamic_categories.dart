/// FORK: m3u-editor's TMDB-derived dynamic categories (Trending, Popular, the
/// per-streaming-service groups, the fork's keyword groups such as
/// "Christmas", …). They are virtual: the editor reports them in the regular
/// category list with an id computed as `900000000 + dynamic_groups.id`
/// (see `DynamicGroup::XTREAM_CATEGORY_ID_OFFSET` in m3u-editor), so a plain
/// numeric id at or above the offset identifies one without an extra lookup.
library;

import 'package:m3u_tv/services/domain_models.dart';

/// Category ids at or above this value belong to m3u-editor dynamic groups.
const int kDynamicCategoryIdOffset = 900000000;

/// Whether [categoryId] is an m3u-editor dynamic-category id.
bool isDynamicCategoryId(String? categoryId) {
  final id = int.tryParse(categoryId ?? '');
  return id != null && id >= kDynamicCategoryIdOffset;
}

/// FORK: dynamic sources that exist only to supply a sort rank. The app's
/// sort menu orders by their TMDB lists, so their category tabs would be
/// redundant — they stay in the category payload (the rank map is keyed by
/// category id) but are hidden from the tab strip.
const Set<String> kRankOnlyDynamicSources = {'popular', 'trending'};

/// FORK: the category tabs a movies/series surface shows. Once the editor
/// offers dynamic groups those are the app's browsing taxonomy, and the
/// provider's own groups stay hidden: they still hold every title (that is
/// what "All" lists), but browsing happens by dynamic group and by the Genres
/// filter instead. Rank-only groups (Popular, Trending Today/This Week) are
/// hidden too. The DVR library category is the exception — it is not part of
/// the provider taxonomy the dynamic groups replace, so its tab stays.
/// Without any dynamic group every category is shown, so a server that
/// doesn't have the feature looks exactly as it did.
List<Category> visibleMediaCategories(List<Category> categories) {
  final dynamicOnes = [
    for (final category in categories)
      if (isDynamicCategoryId(category.id)) category,
  ];
  if (dynamicOnes.isEmpty) return categories;
  return [
    for (final category in dynamicOnes)
      if (!kRankOnlyDynamicSources.contains(category.dynamicSource)) category,
    // FORK: keep the DVR Recordings tab so recordings stay reachable even
    // though every other provider group is hidden.
    for (final category in categories)
      if (category.dvr && !isDynamicCategoryId(category.id)) category,
  ];
}

/// FORK: the category id of the playlist's Popular dynamic group (the
/// `popular` TMDB source), when it has one. The All tabs use its rank map as
/// their popularity order: every `dynamic_positions` entry is the item's
/// position in that group's TMDB list, and the repository orders unranked
/// rows last. Null when the playlist has no Popular group (or it is empty),
/// which leaves the All tab on provider order.
///
/// Pass the unfiltered category list: [visibleMediaCategories] hides the
/// Popular tab, but its rank is still the default sort.
String? popularDynamicCategoryId(List<Category> categories) {
  for (final category in categories) {
    if (category.dynamicSource == 'popular' &&
        isDynamicCategoryId(category.id)) {
      return category.id;
    }
  }
  return null;
}

/// FORK: the category id of the playlist's trending dynamic group for the
/// given TMDB [window] ('day' or 'week'). Both trending rules share the
/// `trending` source, so the window is what distinguishes them; a trending
/// category without a window is the editor's default, week. Null when the
/// playlist has no such group.
String? trendingDynamicCategoryId(List<Category> categories, String window) {
  for (final category in categories) {
    if (category.dynamicSource == 'trending' &&
        (category.dynamicTimeWindow ?? 'week') == window &&
        isDynamicCategoryId(category.id)) {
      return category.id;
    }
  }
  return null;
}
