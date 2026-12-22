import 'package:flutter_test/flutter_test.dart';
import 'package:m3u_tv/shared/media_genres.dart';

void main() {
  group('splitGenreNames', () {
    test('splits on commas', () {
      expect(splitGenreNames('Action, Comedy'), ['Action', 'Comedy']);
    });

    test('splits on slashes, with or without spaces', () {
      expect(splitGenreNames('Action/Comedy'), ['Action', 'Comedy']);
      expect(splitGenreNames('Action / Comedy'), ['Action', 'Comedy']);
      expect(splitGenreNames('Action /Comedy'), ['Action', 'Comedy']);
    });

    test('handles mixed separators', () {
      expect(splitGenreNames('Action, Drama / Thriller'), [
        'Action',
        'Drama',
        'Thriller',
      ]);
    });

    test('drops blanks and duplicates, preserving order', () {
      expect(splitGenreNames(' Action ,, / Action/ Comedy '), [
        'Action',
        'Comedy',
      ]);
    });

    test('null and blank yield nothing', () {
      expect(splitGenreNames(null), isEmpty);
      expect(splitGenreNames(''), isEmpty);
      expect(splitGenreNames(' / , '), isEmpty);
    });

    test('folds localized spellings into their English names', () {
      expect(splitGenreNames('Äventyr, Komedi'), ['Adventure', 'Comedy']);
      expect(splitGenreNames('Comédie / Musique'), ['Comedy', 'Music']);
      expect(splitGenreNames('Drame, Mystère'), ['Drama', 'Mystery']);
      expect(splitGenreNames('Animazione'), ['Animation']);
      expect(splitGenreNames('Muziek'), ['Music']);
      expect(splitGenreNames('Téléfilm'), ['TV Movie']);
      expect(splitGenreNames('Science-Fiction'), ['Science Fiction']);
      expect(splitGenreNames('Kriminal'), ['Crime']);
    });

    test('canonicalizes English spelling variants', () {
      expect(splitGenreNames('western'), ['Western']);
      expect(splitGenreNames('Reality-TV'), ['Reality']);
      expect(splitGenreNames('Reality TV'), ['Reality']);
      expect(splitGenreNames('Sci-Fi'), ['Science Fiction']);
      expect(splitGenreNames('Silent Movies'), ['Silent']);
      expect(splitGenreNames('Talk Show'), ['Talk']);
      expect(splitGenreNames('Musical'), ['Music']);
      expect(splitGenreNames('Bio'), ['Biography']);
      // Already-canonical names pass through untouched.
      expect(splitGenreNames('Biography'), ['Biography']);
      expect(splitGenreNames('Unknown Genre'), ['Unknown Genre']);
    });

    test('combined source names expand into their canonical genres', () {
      expect(splitGenreNames('Action & Adventure'), ['Action', 'Adventure']);
      expect(splitGenreNames('Sci-Fi & Fantasy'), ['Science Fiction']);
      expect(splitGenreNames('Science Fiction'), ['Science Fiction']);
      expect(splitGenreNames('War'), ['War & Politics']);
      expect(splitGenreNames('War & Politics'), ['War & Politics']);
      expect(splitGenreNames('Krig'), ['War & Politics']);
    });

    test('dedupes names that normalize to the same genre', () {
      expect(splitGenreNames('Western, western, Western'), ['Western']);
      expect(splitGenreNames('Action, Action & Adventure'), [
        'Action',
        'Adventure',
      ]);
      expect(splitGenreNames('Science Fiction, Sci-Fi & Fantasy'), [
        'Science Fiction',
      ]);
    });
  });

  group('matchesSelectedGenres', () {
    test('an empty selection matches everything', () {
      expect(matchesSelectedGenres('Drama', const {}), isTrue);
      expect(matchesSelectedGenres(null, const {}), isTrue);
    });

    test('matches any selected name, slash-separated included', () {
      expect(matchesSelectedGenres('Drama/Thriller', {'Thriller'}), isTrue);
      expect(matchesSelectedGenres('Drama/Thriller', {'Comedy'}), isFalse);
      expect(matchesSelectedGenres(null, {'Drama'}), isFalse);
    });
  });
}
