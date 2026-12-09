import 'package:m3u_tv/services/domain_models.dart';

// FORK: re-selecting the guide's cursor on the channel the full-screen
// player was playing (see LiveTvScreen._revealNowPlayingInGuide). Kept in
// its own file so upstream merges only ever see additive hunks elsewhere.

/// What the full-screen player is (was most recently) playing, published by
/// AppShell when it opens live or catchup content so LiveTvScreen can
/// re-select it in the guide when the player closes. Never cleared on
/// close: each open overwrites it, so a close handler always sees the
/// player's last live/catchup content. AppShell nulls it when non-live
/// content (VOD/series) opens instead.
class PlayerNowPlaying {
  const PlayerNowPlaying({
    required this.channel,
    this.programStart,
    this.programEnd,
  });

  final Channel channel;

  /// Catchup replays: the programme being watched, so the guide selects
  /// that time slot instead of "now". Null for live channels.
  final DateTime? programStart;
  final DateTime? programEnd;
}

/// The real category tab whose slice contains [channel], or null when the
/// channel has no known group or no tab exists for it - the guide then
/// leaves its current category alone rather than hunting for the channel.
Category? categoryForChannel(Channel channel, List<Category> categories) {
  final id = channel.categoryId;
  if (id == null || id.isEmpty) return null;
  for (final category in categories) {
    if (category.id == id) return category;
  }
  return null;
}
