import 'package:dpad/dpad.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/shared/app_button.dart';
import 'package:m3u_tv/shared/media_browsing_widgets.dart';
import 'package:m3u_tv/shared/media_category_nav.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final tabs = [
    const CategoryTabData(id: '', name: 'All'),
    const CategoryTabData(id: '20', name: 'Action'),
    const CategoryTabData(id: '21', name: 'Drama'),
  ];

  Widget buildNav({
    required bool useSidebarLayout,
    List<CategoryTabData>? tabsOverride,
    Map<String, int>? categoryCounts,
    String selectedId = '',
    ValueChanged<String>? onSelected,
  }) {
    return MaterialApp(
      theme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        body: MediaCategoryNav(
          useSidebarLayout: useSidebarLayout,
          query: '',
          onQueryChanged: (_) {},
          searchHint: 'Search...',
          tabs: tabsOverride ?? tabs,
          selectedId: selectedId,
          onSelected: onSelected ?? (_) {},
          filterButtonLabel: 'Filter',
          filterScreenTitle: 'Categories',
          categoryCounts: categoryCounts,
        ),
      ),
    );
  }

  group('MediaCategoryNav sidebar layout', () {
    testWidgets('renders search field and vertical category list', (
      tester,
    ) async {
      await tester.pumpWidget(buildNav(useSidebarLayout: true));
      await tester.pumpAndSettle();

      // The sidebar strip's search field is click-to-activate (see
      // InlineMediaSearchField.activateOnSelect) — it shows as a
      // DpadInkWell button, not a live TextField, until Select is pressed.
      expect(find.byType(TextField), findsNothing);
      expect(find.text('Search...'), findsOneWidget);
      expect(find.byType(VerticalCategoryList), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Action'), findsOneWidget);
      expect(find.text('Drama'), findsOneWidget);
      expect(find.text('Filter'), findsNothing);
    });

    testWidgets('tapping a category chip calls onSelected', (tester) async {
      String? selected;
      await tester.pumpWidget(
        buildNav(useSidebarLayout: true, onSelected: (id) => selected = id),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Action'));
      await tester.pumpAndSettle();

      expect(selected, '20');
    });

    testWidgets('renders leading and trailing slots', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: Scaffold(
            body: MediaCategoryNav(
              useSidebarLayout: true,
              query: '',
              onQueryChanged: (_) {},
              searchHint: 'Search...',
              tabs: tabs,
              selectedId: '',
              onSelected: (_) {},
              filterButtonLabel: 'Filter',
              filterScreenTitle: 'Categories',
              leading: const Icon(Icons.grid_view),
              trailing: const Text('Multiview'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.grid_view), findsOneWidget);
      expect(find.text('Multiview'), findsOneWidget);
    });

    testWidgets('hides category list when tabs is empty', (tester) async {
      await tester.pumpWidget(
        buildNav(useSidebarLayout: true, tabsOverride: const []),
      );
      await tester.pumpAndSettle();

      expect(find.byType(VerticalCategoryList), findsNothing);
    });

    // FORK: the player-close guide re-selection and Back-from-Search select a
    // group without focusing the strip, so the strip must scroll to it.
    group('selected group reveal', () {
      List<CategoryTabData> manyTabs() => [
        const CategoryTabData(id: '', name: 'All'),
        for (var i = 0; i < 30; i++)
          CategoryTabData(id: 'g$i', name: 'Group $i'),
      ];

      ScrollPosition stripPosition(WidgetTester tester) => tester
          .state<ScrollableState>(
            find.descendant(
              of: find.byType(VerticalCategoryList),
              matching: find.byType(Scrollable),
            ),
          )
          .position;

      testWidgets('scrolls to a selected group that is out of view', (
        tester,
      ) async {
        final tabs = manyTabs();
        await tester.pumpWidget(
          buildNav(useSidebarLayout: true, tabsOverride: tabs),
        );
        await tester.pumpAndSettle();
        expect(stripPosition(tester).pixels, 0);
        // Lazily built: far below the viewport, so not built at all.
        expect(find.text('Group 25'), findsNothing);

        await tester.pumpWidget(
          buildNav(
            useSidebarLayout: true,
            tabsOverride: tabs,
            selectedId: 'g25',
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Group 25'), findsOneWidget);
        final listRect = tester.getRect(find.byType(ListView));
        final chipRect = tester.getRect(find.text('Group 25'));
        expect(chipRect.top, greaterThanOrEqualTo(listRect.top));
        expect(chipRect.bottom, lessThanOrEqualTo(listRect.bottom));
      });

      testWidgets('leaves the strip alone when the group is already visible', (
        tester,
      ) async {
        final tabs = manyTabs();
        await tester.pumpWidget(
          buildNav(
            useSidebarLayout: true,
            tabsOverride: tabs,
            selectedId: 'g1',
          ),
        );
        await tester.pumpAndSettle();

        await tester.pumpWidget(
          buildNav(
            useSidebarLayout: true,
            tabsOverride: tabs,
            selectedId: 'g2',
          ),
        );
        await tester.pumpAndSettle();

        expect(stripPosition(tester).pixels, 0);
      });
    });
  });

  group('MediaCategoryNav stacked layout', () {
    testWidgets('renders search field and Filter button instead of chips', (
      tester,
    ) async {
      await tester.pumpWidget(buildNav(useSidebarLayout: false));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Filter'), findsOneWidget);
      expect(find.text('Action'), findsNothing);
    });

    testWidgets('three action buttons share equal thirds on a phone', (
      tester,
    ) async {
      // A typical phone width: narrow enough that plain icon+label buttons
      // would overflow at a third each.
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: Scaffold(
            body: MediaCategoryNav(
              useSidebarLayout: false,
              query: '',
              onQueryChanged: (_) {},
              searchHint: 'Search...',
              tabs: const [CategoryTabData(id: '', name: 'All')],
              selectedId: '',
              onSelected: (_) {},
              filterButtonLabel: 'Filter',
              filterScreenTitle: 'Categories',
              leading: AppButton(
                label: 'Sort',
                icon: Icons.sort,
                shrinkLabel: true,
                compact: true,
                onPressed: () {},
              ),
              extraActions: [
                AppButton(
                  label: 'Genres (2)',
                  icon: Icons.local_offer,
                  shrinkLabel: true,
                  compact: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      double widthOf(String label) =>
          tester.getSize(find.widgetWithText(AppButton, label)).width;

      final sort = widthOf('Sort');
      expect(widthOf('Filter'), closeTo(sort, 1));
      expect(widthOf('Genres (2)'), closeTo(sort, 1));

      // Compact action buttons: shorter than the standard 48pt minimum.
      for (final label in ['Sort', 'Filter', 'Genres (2)']) {
        expect(
          tester.getSize(find.widgetWithText(AppButton, label)).height,
          lessThan(44),
        );
      }
    });

    testWidgets(
      'a shrinkLabel action without compact keeps the standard size',
      (
        tester,
      ) async {
        // TV/desktop pass shrinkLabel without compact, so the sidebar buttons
        // stay at the standard height.
        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(useMaterial3: true),
            home: Scaffold(
              body: MediaCategoryNav(
                useSidebarLayout: false,
                query: '',
                onQueryChanged: (_) {},
                searchHint: 'Search...',
                tabs: const [CategoryTabData(id: '', name: 'All')],
                selectedId: '',
                onSelected: (_) {},
                filterButtonLabel: 'Filter',
                filterScreenTitle: 'Categories',
                leading: AppButton(
                  label: 'Sort',
                  icon: Icons.sort,
                  shrinkLabel: true,
                  onPressed: () {},
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          tester.getSize(find.widgetWithText(AppButton, 'Sort')).height,
          greaterThanOrEqualTo(48),
        );
      },
    );

    testWidgets('hides Filter button when tabs is empty', (tester) async {
      await tester.pumpWidget(
        buildNav(useSidebarLayout: false, tabsOverride: const []),
      );
      await tester.pumpAndSettle();

      expect(find.text('Filter'), findsNothing);
    });

    testWidgets(
      'tapping Filter pushes MediaCategoryFilterScreen and applies selection',
      (tester) async {
        String? selected;
        await tester.pumpWidget(
          buildNav(useSidebarLayout: false, onSelected: (id) => selected = id),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Filter'));
        await tester.pumpAndSettle();

        expect(find.byType(MediaCategoryFilterScreen), findsOneWidget);
        expect(find.text('Categories'), findsOneWidget);
        expect(find.text('Action'), findsOneWidget);

        await tester.tap(find.text('Action'));
        await tester.pumpAndSettle();

        expect(find.byType(MediaCategoryFilterScreen), findsNothing);
        expect(selected, '20');
      },
    );
  });

  group('MediaCategoryNav strip d-pad navigation', () {
    List<CategoryTabData> manyTabs() => [
      const CategoryTabData(id: '', name: 'All'),
      for (var i = 0; i < 60; i++) CategoryTabData(id: 'g$i', name: 'Group $i'),
    ];

    // Mirrors Live TV's strip: the group list sits below the search field and
    // the EPG / Multiview / Sort actions, all inside one DpadRegion.
    Widget buildNavWithDpad(
      List<CategoryTabData> tabs, {
      String selectedId = '',
    }) {
      return MaterialApp(
        theme: ThemeData.dark(useMaterial3: true),
        builder: Dpad.wrap(),
        home: Scaffold(
          body: MediaCategoryNav(
            useSidebarLayout: true,
            query: '',
            onQueryChanged: (_) {},
            searchHint: 'Search...',
            tabs: tabs,
            selectedId: selectedId,
            onSelected: (_) {},
            filterButtonLabel: 'Filter',
            filterScreenTitle: 'Categories',
            leading: AppButton(label: 'EPG', onPressed: () {}),
            trailing: AppButton(label: 'Multiview', onPressed: () {}),
            extraActions: [AppButton(label: 'Sort', onPressed: () {})],
          ),
        ),
      );
    }

    FocusNode focusableNode(WidgetTester tester, String label) => tester
        .widget<DpadFocusable>(
          find
              .ancestor(
                of: find.text(label),
                matching: find.byType(DpadFocusable),
              )
              .first,
        )
        .focusNode!;

    String describeFocus() {
      final focused = FocusManager.instance.primaryFocus;
      if (focused == null) return '<none>';
      final context = focused.context;
      if (context == null) return '<detached>';
      final chip = context.findAncestorWidgetOfExactType<CategoryFilterChip>();
      if (chip != null) return 'chip:${chip.label}';
      final button = context.findAncestorWidgetOfExactType<AppButton>();
      if (button != null) return 'button:${button.label}';
      return 'other:${context.widget.runtimeType}';
    }

    /// Lands focus on [label]'s group after revealing it, and waits for the
    /// reveal animation to finish.
    Future<FocusNode> focusGroup(
      WidgetTester tester,
      List<CategoryTabData> tabs,
      String label, {
      required String id,
    }) async {
      await tester.pumpWidget(buildNavWithDpad(tabs));
      await tester.pumpAndSettle();
      await tester.pumpWidget(buildNavWithDpad(tabs, selectedId: id));
      await tester.pumpAndSettle();
      final node = focusableNode(tester, label)..requestFocus();
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, same(node));
      return node;
    }

    testWidgets('rapid Up presses stay inside the group list', (tester) async {
      final tabs = manyTabs();
      final start = await focusGroup(tester, tabs, 'Group 20', id: 'g20');

      // A held D-pad delivers several repeats between frames (more of them
      // when the preview player is dragging the frame rate down). Focus must
      // walk or scroll the list and never leak to the actions above it just
      // because the next chip is not built yet.
      final escapes = <String>[];
      for (var i = 0; i < 15; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        final described = describeFocus();
        if (!described.startsWith('chip:')) escapes.add('$i -> $described');
      }
      expect(escapes, isEmpty, reason: 'focus escaped the category list');
      expect(FocusManager.instance.primaryFocus, isNot(same(start)));

      // Let any in-flight lazy-list scroll retry land; it must stay on chips.
      for (var i = 0; i < 60; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(describeFocus(), startsWith('chip:'));
    });

    testWidgets('Up at the first group reaches the actions above', (
      tester,
    ) async {
      final tabs = manyTabs();
      await tester.pumpWidget(buildNavWithDpad(tabs));
      await tester.pumpAndSettle();
      // 'All' is the first chip, already built at the top of the strip.
      final node = focusableNode(tester, 'All')..requestFocus();
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, same(node));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();

      expect(describeFocus(), isNot(startsWith('chip:')));
    });

    testWidgets('Down from the actions enters the group list', (tester) async {
      await tester.pumpWidget(buildNavWithDpad(manyTabs()));
      await tester.pumpAndSettle();
      final sort = focusableNode(tester, 'Sort')..requestFocus();
      await tester.pumpAndSettle();
      expect(FocusManager.instance.primaryFocus, same(sort));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();

      expect(describeFocus(), startsWith('chip:'));
    });
  });

  group('MediaCategoryFilterScreen', () {
    testWidgets('shows all tab names and counts, marks selection', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData.dark(useMaterial3: true),
          home: MediaCategoryFilterScreen(
            title: 'Categories',
            tabs: tabs,
            selectedId: '20',
            counts: const {'': 3, '20': 2, '21': 1},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('All'), findsOneWidget);
      expect(find.text('Action'), findsOneWidget);
      expect(find.text('Drama'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);

      final actionTile = tester.widget<ListTile>(
        find.ancestor(
          of: find.text('Action'),
          matching: find.byType(ListTile),
        ),
      );
      expect(actionTile.selected, isTrue);
    });
  });
}
