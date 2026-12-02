import 'package:m3u_tv/services/domain_models.dart';

/// Live provider groups this fork hides from the app UI while the group
/// itself stays in the playlist (other clients, e.g. TiviMate, keep it).
///
/// Filtered by group *name*, not id: provider re-syncs can renumber group
/// ids, but the name survives them. Applied when a source's catalog is
/// fetched/staged ([filterHiddenLiveCategories],
/// [filterHiddenLiveChannels]) so hidden groups never reach the category
/// tabs, the All-Channels list, search, the EPG timeline or the local
/// catalog database.
const kHiddenLiveGroupNames = <String>{'Go-To Channels'};

/// Drops hidden live groups from a category list.
List<Category> filterHiddenLiveCategories(List<Category> categories) {
  if (kHiddenLiveGroupNames.isEmpty) return categories;
  final visible = categories
      .where((category) => !kHiddenLiveGroupNames.contains(category.name))
      .toList(growable: false);
  return visible;
}

/// Drops channels whose primary category is a hidden live group.
///
/// Hidden ids are resolved from the *unfiltered* category list so callers can
/// filter categories and channels from the same source snapshot. Channels
/// with no category (or one that isn't hidden) are kept.
List<Channel> filterHiddenLiveChannels(
  List<Category> unfilteredCategories,
  List<Channel> channels,
) {
  final hiddenIds = <String>{
    for (final category in unfilteredCategories)
      if (kHiddenLiveGroupNames.contains(category.name)) category.id,
  };
  if (hiddenIds.isEmpty) return channels;
  return channels
      .where(
        (channel) =>
            channel.categoryId == null || !hiddenIds.contains(channel.categoryId),
      )
      .toList(growable: false);
}
