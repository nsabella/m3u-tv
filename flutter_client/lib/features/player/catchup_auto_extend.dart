import 'dart:async';

import 'package:m3u_tv/features/player/catchup_timeline.dart';

/// FORK: auto-extends a catchup stream when the show it archives is still
/// airing — upstream ends playback when the archive runs out. The logic
/// lives here so `player_screen.dart` (a hot upstream file) only keeps a
/// one-line hook in its completed-state block; on merges, re-check that
/// hook rather than this file.
typedef CatchupAutoExtendReopen = Future<void> Function(
  CatchupTimeline timeline,
  String url,
);

/// Reopens the catchup stream with a longer archive window when the
/// programme is still airing and the show hasn't finished (the launcher
/// marks that in [metadata]). The reopened archive starts at the minute of
/// [currentStreamPosition] and keeps playing via [reopen]; returns false
/// when there's nothing to extend to, so the caller falls through to the
/// normal end-of-stream handling.
bool autoExtendCatchup({
  required CatchupTimeline? catchup,
  required Map<String, Object?> metadata,
  required Duration currentStreamPosition,
  required DateTime now,
  required String? Function(DateTime start, Duration length) resolveUrl,
  required CatchupAutoExtendReopen reopen,
}) {
  if (catchup == null || metadata['airing'] != true) return false;
  final airingEnd = DateTime.tryParse('${metadata['program_end_real'] ?? ''}');
  if (airingEnd == null) return false;
  final target = catchup.extensionEnd(now: now, airingEnd: airingEnd);
  if (target == null) return false;
  final from = catchup.positionOf(currentStreamPosition);
  final windowStart = CatchupTimeline.floorToMinute(
    catchup.programStart.add(from),
  );
  if (!windowStart.isBefore(target)) return false;
  final url = resolveUrl(windowStart, target.difference(windowStart));
  if (url == null) return false;
  unawaited(
    reopen(
      CatchupTimeline(
        programStart: catchup.programStart,
        programEnd: target,
        streamStart: windowStart,
      ),
      url,
    ),
  );
  return true;
}
