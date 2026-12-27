// FORK: helpers for the duplicate-copy grouping the m3u-editor fork feeds us
// (see `duplicate_key` / `clean_title` on `get_vod_streams` / `get_series`).
//
// The editor ships the same movie/series several times (one per provider feed
// or quality), all sharing a `duplicate_key` (one per TMDB title) and a
// `clean_title` (the provider prefixes stripped). The catalog stores one row
// per copy; these helpers decide which copy represents the group and what
// title the app shows.

/// Provider prefix marking the English feed: "EN - " / "EN- " (but not a
/// title that merely starts with "En", e.g. "En attendant Bojangles").
final RegExp _englishPrefix = RegExp(r'^EN\s*-', caseSensitive: false);

final RegExp _quality4k = RegExp(r'\b4K\b', caseSensitive: false);
final RegExp _qualityFhd = RegExp(r'\bFHD\b|\b1080[pi]?\b', caseSensitive: false);
final RegExp _qualityHd = RegExp(r'\bHD\b', caseSensitive: false);
final RegExp _qualityLow = RegExp(r'\bSD\b|\bCAM\b', caseSensitive: false);

/// True when [name] carries the provider's English-feed prefix.
bool isEnglishVariant(String name) => _englishPrefix.hasMatch(name);

/// Coarse quality tier from the provider name: 0 = 4K, 1 = FHD/1080,
/// 2 = HD, 3 = unlabeled, 4 = SD/CAM.
int qualityTier(String name) {
  if (_quality4k.hasMatch(name)) return 0;
  if (_qualityFhd.hasMatch(name)) return 1;
  if (_qualityHd.hasMatch(name)) return 2;
  if (_qualityLow.hasMatch(name)) return 4;
  return 3;
}

/// Rank of a copy within its duplicate group; lower wins. English copies
/// first, then the best quality, so the collapsed entry faces the copy the
/// user most likely wants to play.
int variantPreference(String name) => (isEnglishVariant(name) ? 0 : 10) + qualityTier(name);

/// The title to display for a catalog entry: the editor's prefix-free
/// `clean_title` when present (every non-DVR row carries one), else the raw
/// provider name.
String displayTitle({required String name, String? cleanTitle}) {
  final clean = cleanTitle?.trim();
  return (clean == null || clean.isEmpty) ? name : clean;
}

/// The provider-specific part [cleanTitle] stripped from [name] ("EN",
/// "SC-4K"), for the version picker's subtitle and the detail page's source
/// chip. Null when the name carries no recognisable prefix.
String? variantLabel({required String name, String? cleanTitle}) {
  final clean = cleanTitle?.trim();
  if (clean == null || clean.isEmpty || clean == name) return null;
  final index = name.indexOf(clean);
  if (index <= 0) return null;
  final label = name
      .substring(0, index)
      .replaceAll(RegExp(r'[-\s]+$'), '')
      .trim();
  return label.isEmpty ? null : label;
}
