import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('Movie repository tests', () {
    test('getMovieById returns movie with matching ID', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('batman');

      expect(movie, isNotNull);
      expect(movie?.id, 'batman');
      expect(movie?.title, 'Batman Begins');
    });

    test('getMovieById returns null for missing ID', () {
      final MovieRepository repository = MovieRepository();
      final Movie? movie = repository.getMovieById('superman');

      expect(movie, isNull);
    });

    test('loadMoviesFromAsset reads the bundled JSON movies', () async {
      final MovieRepository repository = MovieRepository();

      final List<Movie> movies = await repository.loadMoviesFromAsset();

      expect(movies.length, 3);
      expect(movies[0].id, 'batman');
      expect(movies[1].id, 'angry_birds');
      expect(movies[2].id, 'alien');

      expect(repository.getMovies(), movies);
    });
  });
}
