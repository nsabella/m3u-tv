// FORK: TiviMate-style stream quality badges (resolution tier / exact
// resolution, framerate, audio layout) rendered at the bottom of the
// top-left player overlays. Entirely fork-only: formatting helpers are
// pure functions over PlaybackState's detected stream properties, and the
// badge row is a standalone widget so merges never touch upstream code
// here.

import 'package:material_ui/material_ui.dart';

/// Resolution tier label from the detected video height (TiviMate's
/// SD/HD/FHD/4K buckets).
String? resolutionTier(int? height) {
  if (height == null || height <= 0) return null;
  if (height >= 1440) return '4K';
  if (height >= 1080) return 'FHD';
  if (height >= 720) return 'HD';
  return 'SD';
}

/// `1920×1080` exact-resolution text from the detected video dimensions.
String? exactResolutionText(int? width, int? height) {
  if (width == null || height == null || width <= 0 || height <= 0) {
    return null;
  }
  return '$width×$height';
}

/// `25 FPS` framerate text from the detected video framerate.
String? fpsText(double? fps) {
  if (fps == null || fps <= 0) return null;
  return '${fps.round()} FPS';
}

/// Audio layout text from the detected channel count: mono / stereo /
/// 5.1 / 7.1, with an `N.0`-style fallback for other counts.
String? audioLayoutText(int? channels) {
  if (channels == null || channels <= 0) return null;
  switch (channels) {
    case 1:
      return 'Mono';
    case 2:
      return 'Stereo';
    case 6:
      return '5.1';
    case 8:
      return '7.1';
    default:
      return '$channels.0';
  }
}

/// Row of TiviMate-style quality chips: dark text on light-gray rounded
/// rectangles. Only chips with a non-null value are rendered; the row
/// itself collapses when nothing is available.
class QualityBadgeRow extends StatelessWidget {
  const QualityBadgeRow({required this.badges, super.key});

  /// Badge labels to render, in order. Null/empty entries are skipped.
  final List<String?> badges;

  static const _badgeBackground = Color(0xFFD9D9D9);
  static const _badgeForeground = Color(0xFF1A1A1A);

  @override
  Widget build(BuildContext context) {
    final labels = badges.whereType<String>().where((label) => label.isNotEmpty).toList();
    if (labels.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final style = theme.textTheme.labelSmall?.copyWith(
      color: _badgeForeground,
      fontWeight: FontWeight.w700,
    );

    return Wrap(
      spacing: 6,
      runSpacing: 4,
      children: [
        for (final label in labels)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: _badgeBackground,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(label, style: style),
          ),
      ],
    );
  }
}
