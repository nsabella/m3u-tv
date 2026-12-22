import 'package:dpad/dpad.dart';
import 'package:m3u_tv/l10n/app_localizations.dart';
import 'package:m3u_tv/shared/app_icon.dart';
import 'package:m3u_tv/shared/app_menu_dialog.dart';
import 'package:m3u_tv/shared/app_modal.dart';
import 'package:m3u_tv/shared/image_quality_scope.dart';
import 'package:m3u_tv/shared/sort_option_row.dart';
import 'package:material_ui/material_ui.dart';

/// FORK: shows the "Genres" multi-select modal shared by the Movies and
/// Series grids, modeled on `showMediaSortDialog`. Returns the newly selected
/// genre set when the dialog is closed with Close, or null when it was
/// dismissed without one (back, tap outside) - the screen then keeps its
/// current filter. Tapping a genre toggles it in place; the selection is
/// applied once, after the dialog closes, so the grid behind it never
/// reloads (and steals focus) mid-pick.
///
/// Selecting no genre means unfiltered; several selected genres match a title
/// carrying any one of them.
Future<Set<String>?> showMediaGenreFilterDialog(
  BuildContext context, {
  required String title,
  required List<String> genres,
  required Set<String> selected,
}) {
  return showAppDialog<Set<String>>(
    context: context,
    builder: (dialogContext) =>
        _GenreFilterDialog(title: title, genres: genres, selected: selected),
  );
}

class _GenreFilterDialog extends StatefulWidget {
  const _GenreFilterDialog({
    required this.title,
    required this.genres,
    required this.selected,
  });

  final String title;
  final List<String> genres;
  final Set<String> selected;

  @override
  State<_GenreFilterDialog> createState() => _GenreFilterDialogState();
}

class _GenreFilterDialogState extends State<_GenreFilterDialog> {
  late final Set<String> _selected = {...widget.selected};

  void _toggle(String genre) {
    setState(() {
      if (!_selected.remove(genre)) _selected.add(genre);
    });
  }

  void _clear() {
    if (_selected.isEmpty) return;
    setState(_selected.clear);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final scale = FontSizeScope.scaleOf(context);
    final genres = widget.genres;
    // Autofocus the first selected genre wherever it sits, so d-pad down
    // walks naturally through the rest.
    String? firstSelected;
    for (final genre in genres) {
      if (_selected.contains(genre)) {
        firstSelected = genre;
        break;
      }
    }
    return PopScope<Set<String>>(
      // Back (remote) applies the selection too, exactly like Close: the
      // default pop would return null and leave the grid as it was.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        Navigator.of(context).pop(<String>{..._selected});
      },
      child: AppMenuDialog(
        title: Row(
          children: [
            AppIcon(Icons.local_offer, size: 18 * scale),
            SizedBox(width: 8 * scale),
            Expanded(child: Text(widget.title)),
          ],
        ),
        width: 320,
        children: [
          DpadRegion(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (genres.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 16 * scale,
                      horizontal: 24 * scale,
                    ),
                    child: Text(
                      l.mediaGenresEmpty,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                else
                  for (final genre in genres)
                    SortOptionRow(
                      icon: Icons.label_outline,
                      label: genre,
                      isActive: _selected.contains(genre),
                      autofocus: genre == firstSelected,
                      onTap: () => _toggle(genre),
                    ),
                const Divider(),
                SortOptionRow(
                  icon: Icons.clear_all,
                  label: l.mediaGenresClear,
                  onTap: _clear,
                ),
                SortOptionRow(
                  icon: Icons.close,
                  label: l.close,
                  onTap: () =>
                      Navigator.of(context).pop(<String>{..._selected}),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
