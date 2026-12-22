import 'package:m3u_tv/l10n/app_localizations.dart';

/// FORK: genre helpers for the Movies/Series Genres filter.

/// Splits a provider genre string ("Action, Comedy") into trimmed, non-empty
/// names with duplicates dropped, preserving their order. Null or blank input
/// yields an empty list.
List<String> splitGenreNames(String? genre) {
  if (genre == null) return const [];
  return <String>{
    for (final part in genre.split(','))
      if (part.trim().isNotEmpty) part.trim(),
  }.toList(growable: false);
}

/// Whether [genre] carries any of [selected] (OR semantics, matching the SQL
/// filter). An empty selection matches everything.
bool matchesSelectedGenres(String? genre, Set<String> selected) {
  if (selected.isEmpty) return true;
  return splitGenreNames(genre).any(selected.contains);
}

/// The Genres button's label: generic "Genres" while unfiltered, otherwise
/// "Genres (N)" so the button doubles as a status indicator.
String mediaGenresButtonLabel(AppLocalizations l, int selectedCount) =>
    selectedCount == 0
    ? l.mediaGenresButton
    : l.mediaGenresButtonCount(selectedCount);
