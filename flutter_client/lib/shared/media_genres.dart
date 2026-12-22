import 'package:m3u_tv/l10n/app_localizations.dart';

/// FORK: genre helpers for the Movies/Series Genres filter.

/// Splits a provider genre string into trimmed, non-empty names with
/// duplicates dropped, preserving their order. Providers separate names with
/// either a comma ("Action, Comedy") or a slash ("Action / Comedy"), so both
/// are separators; null or blank input yields an empty list. Each name is
/// then normalized through [_genreAliases], which may expand one name into
/// several canonical genres.
List<String> splitGenreNames(String? genre) {
  if (genre == null) return const [];
  final names = <String>{};
  for (final part in genre.split(_genreSeparator)) {
    final trimmed = part.trim();
    if (trimmed.isEmpty) continue;
    final canonical = _genreAliases[trimmed.toLowerCase()];
    if (canonical == null) {
      names.add(trimmed);
    } else {
      names.addAll(canonical);
    }
  }
  return names.toList(growable: false);
}

final RegExp _genreSeparator = RegExp('[,/]');

/// Localized spellings and synonyms the provider mixes into its genre
/// strings, mapped to the English names the rest of the catalog uses (mostly
/// TMDB's). Without this each one-off spelling became its own entry in the
/// filter that matched a single title. Keys are lower-case; values are the
/// canonical display names - a list because one source name can cover several
/// genres ("Action & Adventure" titles belong to both).
const Map<String, List<String>> _genreAliases = {
  // French
  'comédie': ['Comedy'],
  'documentaire': ['Documentary'],
  'drame': ['Drama'],
  'fantastique': ['Fantasy'],
  'histoire': ['History'],
  'horreur': ['Horror'],
  'musique': ['Music'],
  'mystère': ['Mystery'],
  'science-fiction': ['Science Fiction'],
  'téléfilm': ['TV Movie'],
  // Italian
  'animazione': ['Animation'],
  'azione': ['Action'],
  'commedia': ['Comedy'],
  'dramma': ['Drama'],
  'famiglia': ['Family'],
  // Swedish
  'animerat': ['Animation'],
  'familj': ['Family'],
  'historisk': ['History'],
  'komedi': ['Comedy'],
  'krig': ['War & Politics'],
  'kriminal': ['Crime'],
  'mystik': ['Mystery'],
  'romantik': ['Romance'],
  'tv-film': ['TV Movie'],
  'äventyr': ['Adventure'],
  // Dutch
  'muziek': ['Music'],
  // Spelling / synonym variants of English names
  'aventure': ['Adventure'],
  'bio': ['Biography'],
  'familial': ['Family'],
  'musical': ['Music'],
  'reality tv': ['Reality'],
  'reality-tv': ['Reality'],
  'sci-fi': ['Science Fiction'],
  'silent movies': ['Silent'],
  'talk show': ['Talk'],
  'western': ['Western'],
  // Combined categories: the source name disappears, its titles join the
  // canonical genres instead.
  'action & adventure': ['Action', 'Adventure'],
  'sci-fi & fantasy': ['Science Fiction'],
  'war': ['War & Politics'],
};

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
