import 'package:dpad/dpad.dart';
import 'package:flutter/rendering.dart' show RenderAbstractViewport; // FORK
import 'package:m3u_tv/services/domain_models.dart';
import 'package:m3u_tv/shared/app_button.dart';
import 'package:m3u_tv/shared/app_icon.dart';
import 'package:m3u_tv/shared/app_page_route.dart';
import 'package:m3u_tv/shared/app_top_bar.dart';
import 'package:m3u_tv/shared/image_quality_scope.dart';
import 'package:m3u_tv/shared/media_browsing_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Whether [selectedId] names a category missing from a reloaded
/// [categories] list (e.g. after a switch to another playlist), so the screen
/// should fall back to All. All ('' or null) and [favoritesId] are never in
/// the list and never count as missing.
bool isCategorySelectionGone(
  String? selectedId,
  List<Category> categories, {
  required String favoritesId,
}) =>
    selectedId != null &&
    selectedId.isNotEmpty &&
    selectedId != favoritesId &&
    !categories.any((category) => category.id == selectedId);

/// Search + category filter UI shared by media-browsing screens (VOD,
/// Series, Live TV, Requests), with two presentations selected by
/// [useSidebarLayout] — mirrors `RowActionMenu`'s caller-supplied boolean
/// rather than resolving device type internally:
///
/// * **Sidebar layout** (`true` — TV/desktop): a persistent vertical strip
///   rendered between the app's sidebar and the screen's content grid, so
///   both are one d-pad press away instead of requiring a scroll to the top
///   of the grid to reach search/category filtering.
/// * **Stacked layout** (`false` — mobile): the search field stays at the
///   top of the screen as before, and the horizontal category chip bar is
///   replaced by a "Filter" button that pushes [MediaCategoryFilterScreen].
///
/// Callers own their content grid's own [FocusScopeNode]/[DpadRegion] (grid
/// rendering is screen-specific) and pass it as [gridFocusScopeNode] so this
/// widget's strip can hand focus off to it on the right edge; symmetrically,
/// the screen's grid region should call `GlobalKey<MediaCategoryNavState>`'s
/// [MediaCategoryNavState.requestFocus] on its own left edge instead of
/// activating the sidebar directly, deferring that to [onSidebarActivate]
/// which only the strip's own left edge should trigger.
class MediaCategoryNav extends StatefulWidget {
  const MediaCategoryNav({
    super.key,
    required this.useSidebarLayout,
    required this.query,
    required this.onQueryChanged,
    required this.searchHint,
    required this.tabs,
    required this.selectedId,
    required this.onSelected,
    required this.filterButtonLabel,
    required this.filterScreenTitle,
    this.categoryCounts,
    this.leading,
    this.trailing,
    this.extraActions = const [],
    this.onSidebarActivate,
    this.gridFocusScopeNode,
    this.onGridEdgeEnter,
    this.memoryKeyPrefix = 'media-category-nav',
    this.searchAutofocus = false,
    this.onEntryFocusScopeReady,
    this.onTopEdge,
  });

  final bool useSidebarLayout;
  final String query;
  final ValueChanged<String> onQueryChanged;
  final String searchHint;
  final bool searchAutofocus;

  /// Empty ⇒ search-only mode: no vertical list on TV, no Filter button on
  /// mobile.
  final List<CategoryTabData> tabs;
  final String selectedId;
  final ValueChanged<String> onSelected;
  final String filterButtonLabel;
  final String filterScreenTitle;

  /// Per-tab item counts (by [CategoryTabData.id]) shown on
  /// [MediaCategoryFilterScreen]'s rows. Screens compute this themselves —
  /// the underlying category models carry no count field.
  final Map<String, int>? categoryCounts;

  /// e.g. Live TV's view-mode toggle icon.
  final Widget? leading;

  /// e.g. Live TV's Multiview pill button.
  final Widget? trailing;

  /// Further full-width buttons rendered below [leading]/[trailing] on
  /// TV/desktop, and appended alongside them in the mobile action row - e.g.
  /// Live TV's sort button. Kept separate from [leading]/[trailing] rather
  /// than folded into one of them via a `Row` so each stays free to grow to
  /// its full label width without cramping into a shared half-strip.
  final List<Widget> extraActions;

  /// TV/desktop only: the strip's own left edge activates the sidebar.
  final VoidCallback? onSidebarActivate;

  /// TV/desktop only: the caller's content-grid region, so the strip's
  /// right edge can hand focus back to it. Ignored when [onGridEdgeEnter] is
  /// supplied.
  final FocusScopeNode? gridFocusScopeNode;

  /// TV/desktop only: when supplied, called instead of
  /// `gridFocusScopeNode?.requestFocus()` on the strip's right edge. Lets a
  /// caller land focus somewhere more specific than whatever Flutter's own
  /// focus-history last remembered inside that scope (e.g. Live TV's EPG
  /// grid, which should always land on the Channels column rather than a
  /// stale program-grid cell that has since claimed the scope's memory).
  final VoidCallback? onGridEdgeEnter;

  final String memoryKeyPrefix;

  /// TV/desktop only: called once with the strip's own [FocusScopeNode] so
  /// the caller (ultimately AppShell) can always re-enter here first when
  /// the sidebar deactivates, instead of wherever focus was last restored to
  /// by Flutter's own sibling-scope memory. See
  /// `AppShell._deactivateSidebar` for why that matters.
  final ValueChanged<FocusScopeNode>? onEntryFocusScopeReady;

  /// TV/desktop only: called when d-pad Up is pressed at the strip's top
  /// edge. The strip runs inside its own [FocusScope] (so `requestFocus`
  /// can restore whichever item was last focused), but that also bounds
  /// `dpad`'s directional traversal to the scope's own descendants. Up can
  /// never reach anything above the strip on its own, so a caller with
  /// content up there (e.g. a `DpadTabBar`) must be told explicitly and
  /// move focus itself.
  final VoidCallback? onTopEdge;

  @override
  State<MediaCategoryNav> createState() => MediaCategoryNavState();
}

class MediaCategoryNavState extends State<MediaCategoryNav> {
  final FocusScopeNode _stripFocusNode = FocusScopeNode();

  @override
  void initState() {
    super.initState();
    if (widget.useSidebarLayout) {
      widget.onEntryFocusScopeReady?.call(_stripFocusNode);
    }
  }

  @override
  void dispose() {
    _stripFocusNode.dispose();
    super.dispose();
  }

  /// Moves d-pad focus into the strip, restoring whichever item was last
  /// focused inside it. Call from a content grid's own left-edge `onEdge`
  /// when [MediaCategoryNav.useSidebarLayout] is true.
  void requestFocus() => _stripFocusNode.requestFocus();

  void _handleStripEdge(TraversalDirection direction) {
    if (direction == TraversalDirection.left) {
      widget.onSidebarActivate?.call();
    } else if (direction == TraversalDirection.right) {
      if (widget.onGridEdgeEnter != null) {
        widget.onGridEdgeEnter!();
      } else {
        widget.gridFocusScopeNode?.requestFocus();
      }
    } else if (direction == TraversalDirection.up) {
      widget.onTopEdge?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.useSidebarLayout
        ? _buildSidebarLayout(context)
        : _buildStackedLayout(context);
  }

  Widget _buildSidebarLayout(BuildContext context) {
    return SizedBox(
      width:
          MediaBrowsingMetrics.interstitialNavWidth *
          FontSizeScope.scaleOf(context),
      child: FocusScope(
        node: _stripFocusNode,
        child: DpadRegion(
          memoryKey: '${widget.memoryKeyPrefix}/strip',
          horizontalEdge: DpadEdgeBehavior.stop,
          verticalEdge: DpadEdgeBehavior.stop,
          // The category list below is its own region. Down has to cross into
          // it rather than being stopped at this region's bottom edge.
          // FORK: re-check on upstream merges (see the category-list region
          // below; the two hunks work as a pair).
          downEdge: DpadEdgeBehavior.leave,
          onEdge: _handleStripEdge,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              MediaBrowsingMetrics.contentPadding,
              MediaBrowsingMetrics.contentPadding,
              MediaBrowsingMetrics.contentPadding,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InlineMediaSearchField(
                  query: widget.query,
                  hintText: widget.searchHint,
                  onChanged: widget.onQueryChanged,
                  autofocus: widget.searchAutofocus,
                  // TV/desktop only: this field sits in the same d-pad
                  // strip as the category list, so plain d-pad traversal
                  // passing over it must not open the keyboard — see
                  // InlineMediaSearchField.activateOnSelect.
                  activateOnSelect: true,
                ),
                if (widget.leading != null) ...[
                  const SizedBox(height: MediaBrowsingMetrics.chipGap),
                  widget.leading!,
                ],
                if (widget.trailing != null) ...[
                  const SizedBox(height: MediaBrowsingMetrics.chipGap),
                  widget.trailing!,
                ],
                for (final action in widget.extraActions) ...[
                  const SizedBox(height: MediaBrowsingMetrics.chipGap),
                  action,
                ],
                if (widget.tabs.isNotEmpty) ...[
                  const SizedBox(height: MediaBrowsingMetrics.itemGap),
                  Expanded(
                    // FORK: re-check on upstream merges (with the strip's
                    // `downEdge: leave` above).
                    //
                    // Its own region: with the actions and search field in
                    // the strip's region, a held Up that outran the list's
                    // lazy building made the traversal policy pick the
                    // actions above (Sort / EPG / search) as the nearest
                    // in-region candidate - focus jumped out of the groups
                    // and the list stopped scrolling. Inside a region the
                    // engine scrolls the list and retries instead, so Up/Down
                    // stay on the chips; only at the true top does `leave`
                    // hand focus back up to the strip's actions.
                    child: DpadRegion(
                      memoryKey: '${widget.memoryKeyPrefix}/strip/categories',
                      horizontalEdge: DpadEdgeBehavior.stop,
                      verticalEdge: DpadEdgeBehavior.stop,
                      upEdge: DpadEdgeBehavior.leave,
                      onEdge: _handleStripEdge,
                      child: VerticalCategoryList(
                        tabs: widget.tabs,
                        selectedId: widget.selectedId,
                        onSelected: widget.onSelected,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStackedLayout(BuildContext context) {
    final actionButtons = [
      if (widget.leading != null) widget.leading!,
      if (widget.tabs.isNotEmpty)
        AppButton(
          label: widget.filterButtonLabel,
          icon: Icons.filter_list,
          // FORK: equal-width thirds can be narrow on phones; ellipsize and
          // go compact rather than overflow (the row bounds each width).
          shrinkLabel: true,
          compact: true,
          onPressed: () => _openFilterScreen(context),
        ),
      if (widget.trailing != null) widget.trailing!,
      ...widget.extraActions,
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        MediaBrowsingMetrics.contentPadding,
        MediaBrowsingMetrics.contentPadding,
        MediaBrowsingMetrics.contentPadding,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InlineMediaSearchField(
            query: widget.query,
            hintText: widget.searchHint,
            onChanged: widget.onQueryChanged,
            autofocus: widget.searchAutofocus,
          ),
          if (actionButtons.isNotEmpty) ...[
            const SizedBox(height: MediaBrowsingMetrics.chipGap),
            _buildActionButtonsRow(actionButtons),
            const SizedBox(height: MediaBrowsingMetrics.chipGap),
          ],
        ],
      ),
    );
  }

  /// Up to three buttons keep the equal-width, full-bleed look — one third
  /// each, which is what the Movies/Series rows use (Sort + Filter + Genres).
  /// Four or more (e.g. Live TV's view toggle + Filter + Multiview + Sort) no
  /// longer fit at equal width, so they fall back to natural-width buttons in
  /// a horizontally scrollable row instead of shrinking further. Squeezed
  /// labels truncate with an ellipsis rather than overflowing (see
  /// `AppButton`).
  Widget _buildActionButtonsRow(List<Widget> actionButtons) {
    // FORK: raised from 2 to 3 so the movies/series Sort + Filter + Genres
    // row shares equal thirds on phones (four or more, e.g. Live TV's, still
    // scroll).
    if (actionButtons.length > 3) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (index, button) in actionButtons.indexed) ...[
              if (index > 0)
                const SizedBox(width: MediaBrowsingMetrics.chipGap),
              button,
            ],
          ],
        ),
      );
    }
    return Row(
      children: [
        for (final (index, button) in actionButtons.indexed) ...[
          if (index > 0) const SizedBox(width: MediaBrowsingMetrics.chipGap),
          Expanded(child: button),
        ],
      ],
    );
  }

  Future<void> _openFilterScreen(BuildContext context) async {
    final result = await Navigator.of(context).push<String>(
      appPageRoute<String>(
        builder: (context) => MediaCategoryFilterScreen(
          title: widget.filterScreenTitle,
          tabs: widget.tabs,
          selectedId: widget.selectedId,
          counts: widget.categoryCounts,
        ),
      ),
    );
    if (result != null) widget.onSelected(result);
  }
}

/// Vertical counterpart to [ScrollableCategoryBar] for the TV/desktop strip
/// — a dedicated widget rather than a `scrollDirection` parameter on
/// [ScrollableCategoryBar], since that widget's horizontal-specific `Row` +
/// fixed 36px height layout doesn't translate to a vertical list.
class VerticalCategoryList extends StatefulWidget {
  const VerticalCategoryList({
    required this.tabs,
    required this.selectedId,
    required this.onSelected,
    super.key,
  });

  final List<CategoryTabData> tabs;
  final String selectedId;
  final ValueChanged<String> onSelected;

  @override
  State<VerticalCategoryList> createState() => _VerticalCategoryListState();
}

class _VerticalCategoryListState extends State<VerticalCategoryList> {
  // FORK: keep the selected group on screen. The screens select a group
  // programmatically when the player closes (the guide re-selects the watched
  // channel) and when Back-from-Search returns to it, without the strip
  // having focus - so the list's own scroll position would otherwise stay
  // wherever it was and hide the selected chip.
  final ScrollController _controller = ScrollController();
  final Map<String, GlobalKey> _chipKeys = <String, GlobalKey>{};

  @override
  void initState() {
    super.initState();
    _scheduleReveal();
  }

  @override
  void didUpdateWidget(covariant VerticalCategoryList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedId != widget.selectedId) _scheduleReveal();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  GlobalKey _keyFor(String id) => _chipKeys.putIfAbsent(id, GlobalKey.new);

  void _scheduleReveal({int attempt = 0}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealSelected(attempt: attempt);
    });
  }

  /// Scrolls the strip so the selected chip is fully visible, if it isn't
  /// already. The chip is lazily built: when it is beyond the built range,
  /// step toward it a viewport at a time (or jump proportionally on the first
  /// pass, while nothing has been measured yet) until it is built, then let
  /// [Scrollable.ensureVisible] land it.
  void _revealSelected({int attempt = 0}) {
    if (!mounted) return;
    final selectedId = widget.selectedId;
    final index = widget.tabs.indexWhere((tab) => tab.id == selectedId);
    if (index < 0) return;
    final chipContext = _chipKeys[selectedId]?.currentContext;
    if (chipContext != null) {
      _revealContext(chipContext);
      return;
    }
    if (attempt >= 12) return;
    if (!_controller.hasClients) {
      _scheduleReveal(attempt: attempt + 1);
      return;
    }
    final position = _controller.position;
    int? firstBuilt;
    int? lastBuilt;
    for (var i = 0; i < widget.tabs.length; i++) {
      if (_chipKeys[widget.tabs[i].id]?.currentContext == null) continue;
      firstBuilt ??= i;
      lastBuilt = i;
    }
    final double target;
    final first = firstBuilt;
    final last = lastBuilt;
    if (first == null || last == null) {
      // Nothing measured yet: rows are similar heights, so the proportional
      // estimate lands close enough for the retry to find it.
      final fraction = widget.tabs.length <= 1
          ? 0.0
          : index / (widget.tabs.length - 1);
      target = position.maxScrollExtent * fraction;
    } else if (index > last) {
      target = position.pixels + position.viewportDimension * 0.8;
    } else if (index < first) {
      target = position.pixels - position.viewportDimension * 0.8;
    } else {
      return;
    }
    if ((target - position.pixels).abs() >= 1) {
      _controller.jumpTo(
        target.clamp(position.minScrollExtent, position.maxScrollExtent),
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealSelected(attempt: attempt + 1);
    });
  }

  void _revealContext(BuildContext chipContext) {
    final position = Scrollable.of(chipContext).position;
    final renderObject = chipContext.findRenderObject();
    final viewport = renderObject == null
        ? null
        : RenderAbstractViewport.maybeOf(renderObject);
    if (renderObject != null && viewport != null) {
      final top = viewport.getOffsetToReveal(renderObject, 0).offset;
      final bottom =
          top + renderObject.paintBounds.height - position.viewportDimension;
      // Fully visible already (top at/after the viewport top, bottom at/before
      // its bottom): leave the strip where the user left it.
      if (top >= position.pixels && bottom <= position.pixels) return;
    }
    Scrollable.ensureVisible(chipContext);
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: ListView.separated(
        controller: _controller,
        padding: EdgeInsets.zero,
        itemCount: widget.tabs.length,
        separatorBuilder: (_, _) =>
            const SizedBox(height: MediaBrowsingMetrics.chipGap),
        itemBuilder: (context, index) {
          final tab = widget.tabs[index];
          return SizedBox(
            key: _keyFor(tab.id),
            width: double.infinity,
            child: CategoryFilterChip(
              label: tab.name,
              isSelected: widget.selectedId == tab.id,
              onTap: () => widget.onSelected(tab.id),
            ),
          );
        },
      ),
    );
  }
}

/// Mobile-only pushed screen listing categories with their item counts,
/// opened from [MediaCategoryNav]'s "Filter" button. Pops with the tapped
/// [CategoryTabData.id], or `null` if dismissed without a selection.
class MediaCategoryFilterScreen extends StatelessWidget {
  const MediaCategoryFilterScreen({
    super.key,
    required this.title,
    required this.tabs,
    required this.selectedId,
    this.counts,
  });

  final String title;
  final List<CategoryTabData> tabs;
  final String selectedId;
  final Map<String, int>? counts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(title: Text(title)),
      body: ListView.separated(
        itemCount: tabs.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final count = counts?[tab.id];
          return ListTile(
            title: Text(tab.name),
            selected: tab.id == selectedId,
            trailing: count == null
                ? const AppIcon(Icons.chevron_right)
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$count',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 4),
                      const AppIcon(Icons.chevron_right),
                    ],
                  ),
            onTap: () => Navigator.of(context).pop(tab.id),
          );
        },
      ),
    );
  }
}
