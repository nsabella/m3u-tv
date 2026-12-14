import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:m3u_tv/navigation/route_names.dart';
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/shared/catalog_window.dart';
import 'package:m3u_tv/shared/media_browsing_widgets.dart';
import 'package:material_ui/material_ui.dart';

// FORK: Back on the Search screen returns to whatever was last played from it
// (live channel -> the EPG guide, movie/series -> its screen with the item
// highlighted). Kept in its own file so upstream merges only ever see small
// additive hunks elsewhere (mirrors features/live_tv/guide_reselect.dart).

/// What the player last opened from the Search screen.
sealed class SearchReturnTarget {
  const SearchReturnTarget();
}

/// A live channel opened from Search: the guide re-selects it on the way
/// back.
final class LiveSearchReturn extends SearchReturnTarget {
  const LiveSearchReturn(this.channel);

  final Channel channel;
}

/// A movie (VOD stream id) opened from Search.
final class VodSearchReturn extends SearchReturnTarget {
  const VodSearchReturn(this.vodId);

  final int vodId;
}

/// A series (series id) opened from Search.
final class SeriesSearchReturn extends SearchReturnTarget {
  const SeriesSearchReturn(this.seriesId);

  final int seriesId;
}

/// The main route whose screen reveals [target].
String mainRouteForSearchReturn(SearchReturnTarget target) => switch (target) {
  LiveSearchReturn() => RouteNames.liveTv,
  VodSearchReturn() => RouteNames.vod,
  SeriesSearchReturn() => RouteNames.series,
};

/// The last thing played from the Search screen; null when the last playback
/// started anywhere else. Read (and cleared) by AppShell when Back lands on
/// the Search screen.
final searchReturnTargetProvider = StateProvider<SearchReturnTarget?>((
  ref,
) {
  return null;
});

/// One-shot request: AppShell navigated to [mainRouteForSearchReturn] and the
/// screen should reveal this target. The screen applies it once and clears
/// it, like `categoryOpenRequestProvider`.
final searchReturnRevealProvider = StateProvider<SearchReturnTarget?>((
  ref,
) {
  return null;
});

/// Lets a section screen (Live TV, Movies, Series) honor
/// [searchReturnRevealProvider] whether it is already alive in its shell
/// branch (it listens) or built by the navigation itself (it reads the
/// pending request on mount). Call [listenForSearchReturnReveals] from
/// `initState`. Same shape as `CategoryOpenRequestListener`.
mixin SearchReturnRevealListener<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  /// The route this screen answers for (a `RouteNames` main route).
  String get revealRoute;

  /// Reveals [target] in this screen. Called at most once per request.
  void revealSearchReturn(SearchReturnTarget target);

  void listenForSearchReturnReveals() {
    ref.listenManual<SearchReturnTarget?>(
      searchReturnRevealProvider,
      (_, request) => _takeSearchReturn(request),
      fireImmediately: true,
    );
  }

  void _takeSearchReturn(SearchReturnTarget? request) {
    if (request == null || mainRouteForSearchReturn(request) != revealRoute) {
      return;
    }
    revealSearchReturn(request);
    // After the frame: a provider can't change while widgets are building,
    // which is where a freshly mounted screen reads it.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final pending = ref.read(searchReturnRevealProvider.notifier);
      if (pending.state == request) pending.state = null;
    });
  }
}

/// The first of the item's groups that exists as a category tab, or null for
/// All. Favorites/an item whose group is gone fall back to All, which always
/// contains it.
String? revealCategoryIdFor({
  String? primaryId,
  List<String> otherIds = const <String>[],
  required List<Category> categories,
}) {
  final wanted = <String>[
    if (primaryId != null && primaryId.isNotEmpty) primaryId,
    for (final id in otherIds)
      if (id.isNotEmpty) id,
  ];
  for (final id in wanted) {
    for (final category in categories) {
      if (category.id == id) return id;
    }
  }
  return null;
}

/// Scroll offset that brings the poster grid row holding [index] to the top
/// of the viewport. [availableWidth] is the grid's content width (the
/// screen's constraints minus its horizontal padding), matching the same
/// values the grid delegate lays out with.
double catalogGridRowOffset({
  required int index,
  required int crossAxisCount,
  required double availableWidth,
  double contentPadding = MediaBrowsingMetrics.contentPadding,
  double gap = MediaBrowsingMetrics.itemGap,
  double aspectRatio = 0.6,
}) {
  if (index <= 0 || crossAxisCount <= 0) return 0;
  final usable = availableWidth - gap * (crossAxisCount - 1);
  if (usable <= 0) return 0;
  final cellWidth = usable / crossAxisCount;
  final rowExtent = cellWidth / aspectRatio + gap;
  return contentPadding + (index ~/ crossAxisCount) * rowExtent;
}

/// Ensures [window] has loaded the row at [index] (loading its page when
/// needed), returning false if it never resolves. The window keeps only a
/// band of rows resident, so the target's page may sit beyond what the first
/// load fetched.
Future<bool> awaitCatalogRow<T>(
  CatalogWindow<T> window,
  int index, {
  Duration timeout = const Duration(seconds: 2),
}) async {
  if (index < 0) return false;
  if (window.itemAt(index) != null) return true;
  final completer = Completer<bool>();
  void onChange() {
    if (completer.isCompleted) return;
    if (window.itemAt(index) != null || window.error != null) {
      completer.complete(window.itemAt(index) != null);
    }
  }

  window
    ..addListener(onChange)
    ..ensureVisible(index, 1);
  try {
    return await completer.future.timeout(
      timeout,
      onTimeout: () => window.itemAt(index) != null,
    );
  } finally {
    window.removeListener(onChange);
  }
}
