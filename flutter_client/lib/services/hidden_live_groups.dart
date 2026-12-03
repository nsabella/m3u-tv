import 'package:m3u_tv/services/domain_models.dart';

/// Live provider groups this fork hides from the app's category tabs while
/// the group and its channels stay in the playlist (other clients, e.g.
/// TiviMate, keep both).
///
/// Filtered by group *name*, not id: provider re-syncs can renumber group
/// ids, but the name survives them. Only the CATEGORY list is filtered — the
/// group's channels stay in the catalog so they surface under All Channels
/// (and stay favoritable; the Go-To Channels copies are the seeded viewer
/// favorites).
const kHiddenLiveGroupNames = <String>{'Go-To Channels'};

/// Drops hidden live groups from a category list.
List<Category> filterHiddenLiveCategories(List<Category> categories) {
  if (kHiddenLiveGroupNames.isEmpty) return categories;
  final visible = categories
      .where((category) => !kHiddenLiveGroupNames.contains(category.name))
      .toList(growable: false);
  return visible;
}
