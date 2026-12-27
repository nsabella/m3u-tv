import 'package:dpad/dpad.dart';
import 'package:m3u_tv/shared/app_icon.dart';
import 'package:m3u_tv/shared/app_menu_dialog.dart';
import 'package:m3u_tv/shared/app_modal.dart';
import 'package:m3u_tv/shared/image_quality_scope.dart';
import 'package:material_ui/material_ui.dart';

/// FORK: one entry in the "choose a version" menu (see
/// [showDuplicateVariantPicker]).
class DuplicateVariantChoice {
  const DuplicateVariantChoice({
    required this.label,
    required this.icon,
    required this.onSelected,
    this.subtitle,
  });

  /// The copy's raw provider name (e.g. `SC-4K - Spider-Man: Brand New Day`).
  final String label;

  /// Extra context - the provider group and file format, e.g.
  /// `|SCA| NORDIC FILMS 4K · MKV`. Null renders no subtitle.
  final String? subtitle;

  final IconData icon;

  /// Runs when this copy is chosen; callers close the dialog themselves.
  final VoidCallback onSelected;
}

/// Opens the version picker for one duplicate group. Each copy of the same
/// title is listed best-first (English feed, then quality); dismissing the
/// menu selects nothing.
///
/// Returns a future that completes once the menu is closed.
Future<void> showDuplicateVariantPicker(
  BuildContext context, {
  required String title,
  required List<DuplicateVariantChoice> choices,
}) {
  return showAppDialog<void>(
    context: context,
    builder: (dialogContext) {
      final scale = FontSizeScope.scaleOf(dialogContext);
      return AppMenuDialog(
        title: Row(
          children: [
            AppIcon(Icons.layers, size: 18 * scale),
            SizedBox(width: 8 * scale),
            Expanded(child: Text(title)),
          ],
        ),
        width: 460,
        children: [
          DpadRegion(
            memoryKey: 'duplicate-variants',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < choices.length; i++)
                  AppMenuOption(
                    icon: choices[i].icon,
                    label: choices[i].label,
                    subtitle: choices[i].subtitle,
                    autofocus: i == 0,
                    onTap: () {
                      Navigator.of(dialogContext).pop();
                      choices[i].onSelected();
                    },
                  ),
              ],
            ),
          ),
        ],
      );
    },
  );
}
