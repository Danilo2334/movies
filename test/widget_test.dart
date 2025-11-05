import 'package:flutter_test/flutter_test.dart';
import 'package:movies_app/features/movies/models/movie.dart';
import 'package:movies_app/features/movies/models/movie_cast.dart';
import 'package:movies_app/features/movies/models/trailer.dart';

void main() {
  test('Movie.fromMap parses numeric rating safely', () {
    final map = {
      'id': '1',
      'title': 'Her',
      'year': 2013,
      'type': 'Drama',
      'duration': '2h 6min',
      'director': 'Spike Jonze',
      'synopsis': 'Plot summary',
      'poster_url': 'https://example.com/poster.jpg',
      'genres': 'Drama, Romance',
      'rating': 8.5,
    };

    final movie = Movie.fromMap(map);

    expect(movie.id, '1');
    expect(movie.title, 'Her');
    expect(movie.year, 2013);
    expect(movie.type, 'Drama');
    expect(movie.duration, '2h 6min');
    expect(movie.director, 'Spike Jonze');
    expect(movie.synopsis, 'Plot summary');
    expect(movie.posterUrl, 'https://example.com/poster.jpg');
    expect(movie.genres, 'Drama, Romance');
    expect(movie.rating, 8.5);
  });

  test('Trailer.fromMap handles nullable fields', () {
    final map = {
      'id': 't1',
      'movie_id': 'm1',
      'title': 'Official Trailer',
      'thumb_url': null,
      'video_url': 'https://example.com/trailer.mp4',
    };

    final trailer = Trailer.fromMap(map);

    expect(trailer.id, 't1');
    expect(trailer.movieId, 'm1');
    expect(trailer.title, 'Official Trailer');
    expect(trailer.thumbUrl, isNull);
    expect(trailer.videoUrl, 'https://example.com/trailer.mp4');
  });

  test('MovieCast.fromMap defaults to empty actor name', () {
    final map = {
      'id': 'c1',
      'movie_id': 'm1',
      'actor_name': null,
      'role_name': 'Lead',
      'avatar_url': 'https://example.com/avatar.jpg',
    };

    final cast = MovieCast.fromMap(map);

    expect(cast.id, 'c1');
    expect(cast.movieId, 'm1');
    expect(cast.actorName, '');
    expect(cast.roleName, 'Lead');
    expect(cast.avatarUrl, 'https://example.com/avatar.jpg');
  });
}
