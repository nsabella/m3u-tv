/// FORK: m3u-editor's TMDB-derived dynamic categories (Trending, Popular, the
/// per-streaming-service groups, the fork's keyword groups such as
/// "Christmas", …). They are virtual: the editor reports them in the regular
/// category list with an id computed as `900000000 + dynamic_groups.id`
/// (see `DynamicGroup::XTREAM_CATEGORY_ID_OFFSET` in m3u-editor), so a plain
/// numeric id at or above the offset identifies one without an extra lookup.
library;

/// Category ids at or above this value belong to m3u-editor dynamic groups.
const int kDynamicCategoryIdOffset = 900000000;

/// Whether [categoryId] is an m3u-editor dynamic-category id.
bool isDynamicCategoryId(String? categoryId) {
  final id = int.tryParse(categoryId ?? '');
  return id != null && id >= kDynamicCategoryIdOffset;
}
