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

/// FORK: the category tabs a movies/series surface shows. Once the editor
/// offers dynamic groups those are the app's browsing taxonomy, and the
/// provider's own groups stay hidden: they still hold every title (that is
/// what "All" lists), but browsing happens by dynamic group and by the Genres
/// filter instead. Without any dynamic group every category is shown, so a
/// server that doesn't have the feature looks exactly as it did.
List<Category> visibleMediaCategories(List<Category> categories) {
  final dynamicOnes = [
    for (final category in categories)
      if (isDynamicCategoryId(category.id)) category,
  ];
  return dynamicOnes.isEmpty ? categories : dynamicOnes;
}
