import '../models/movie.dart';
import '../models/movie_cast.dart';
import '../models/trailer.dart';

/// Repository that returns static data to mimic the design mockups.
class MoviesRepository {
  Future<List<Movie>> getTopMovies() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return _sampleMovies.map(Movie.fromMap).toList();
  }

  Future<List<Trailer>> getTrailers() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return _sampleTrailers.map(Trailer.fromMap).toList();
  }

  Future<Movie?> getMovieById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final map =
        _sampleMovies.firstWhere((movie) => movie['id'] == id, orElse: () => {});
    if (map.isEmpty) return null;
    return Movie.fromMap(map);
  }

  Future<List<MovieCast>> getCastByMovie(String movieId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final items = _sampleCast[movieId] ?? [];
    return items.map(MovieCast.fromMap).toList();
  }
}

final List<Map<String, dynamic>> _sampleMovies = [
  {
    'id': 'irishman',
    'title': 'The Irishman',
    'year': 2019,
    'type': 'Crime',
    'duration': '3h 29m',
    'director': 'Martin Scorsese',
    'synopsis':
        'Frank Sheeran looks back on his work as a hitman for mobster Russell Bufalino and his involvement in the disappearance of Jimmy Hoffa.',
    'poster_url':
        'https://image.tmdb.org/t/p/w500/qbYgqOczabWNn2XKwgMtVrntBf1.jpg',
    'genres': 'Crime, Drama, Thriller',
    'rating': 4.7,
  },
  {
    'id': 'her',
    'title': 'Her',
    'year': 2013,
    'type': 'Drama',
    'duration': '2h 6min',
    'director': 'Spike Jonze',
    'synopsis':
        'In a near future, a lonely writer develops an unlikely relationship with an operating system designed to meet his every need.',
    'poster_url':
        'https://image.tmdb.org/t/p/w500/pVGzV02qmHVoKx9ehBNyTtRIcoG.jpg',
    'genres': 'Drama, Romance, Sci-Fi',
    'rating': 4.5,
  },
  {
    'id': 'joker',
    'title': 'Joker',
    'year': 2019,
    'type': 'Drama',
    'duration': '2h 2m',
    'director': 'Todd Phillips',
    'synopsis':
        'In Gotham\'s fractured society, a clown-for-hire struggling with mental health ignites a violent revolution after embracing the persona of Joker.',
    'poster_url':
        'https://image.tmdb.org/t/p/w500/udDclJoHjfjb8Ekgsd4FDteOkCU.jpg',
    'genres': 'Crime, Drama, Thriller',
    'rating': 4.6,
  },
];

final List<Map<String, dynamic>> _sampleTrailers = [
  {
    'id': 'tr1',
    'movie_id': 'her',
    'title': 'Her Trailer',
    'thumb_url':
        'https://image.tmdb.org/t/p/w500/1vpzmsDfmwYAhZ2KQzA94ppIelA.jpg',
    'video_url': 'https://example.com/her-trailer.mp4',
  },
  {
    'id': 'tr2',
    'movie_id': 'irishman',
    'title': 'The Irishman Trailer',
    'thumb_url':
        'https://image.tmdb.org/t/p/w500/8YFL5QQVPy3AgrEQxNYVSgiPEbe.jpg',
    'video_url': 'https://example.com/irishman-trailer.mp4',
  },
  {
    'id': 'tr3',
    'movie_id': 'joker',
    'title': 'Joker Trailer',
    'thumb_url':
        'https://image.tmdb.org/t/p/w500/hjie6Wbq5ZviQjV54MaO3tsD3pK.jpg',
    'video_url': 'https://example.com/joker-trailer.mp4',
  },
  {
    'id': 'tr4',
    'movie_id': 'her',
    'title': 'Her Featurette',
    'thumb_url':
        'https://image.tmdb.org/t/p/w500/9dBWXbnbt8VGy8XMiYt3yRyvE4w.jpg',
    'video_url': 'https://example.com/her-featurette.mp4',
  },
];

final Map<String, List<Map<String, dynamic>>> _sampleCast = {
  'her': [
    {
      'id': 'cast1',
      'movie_id': 'her',
      'actor_name': 'Joaquin Phoenix',
      'role_name': 'Theodore Twombly',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/kWqDxfY3RnSkCRKqb1JQ4V4YQMC.jpg',
    },
    {
      'id': 'cast2',
      'movie_id': 'her',
      'actor_name': 'Spike Jonze',
      'role_name': 'Director',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/wH0KRZ6JDjH8ofu5pY88MtKe3wW.jpg',
    },
    {
      'id': 'cast3',
      'movie_id': 'her',
      'actor_name': 'Scarlett Johansson',
      'role_name': 'Samantha (voice)',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/6Mvsenwm4Bn3f7R7OWLS4b1uhKk.jpg',
    },
    {
      'id': 'cast4',
      'movie_id': 'her',
      'actor_name': 'Rooney Mara',
      'role_name': 'Catherine Klausen',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/9z8wV8YdOMf5VzBkYOPJv1iYzfS.jpg',
    },
    {
      'id': 'cast5',
      'movie_id': 'her',
      'actor_name': 'Olivia Wilde',
      'role_name': 'Blind Date',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/zQFQc4GMrpW0yeT2WXzjthvoqPt.jpg',
    },
  ],
  'irishman': [
    {
      'id': 'cast6',
      'movie_id': 'irishman',
      'actor_name': 'Robert De Niro',
      'role_name': 'Frank Sheeran',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/cT8htcckIuyI1Lqwt1CvD02ynTh.jpg',
    },
    {
      'id': 'cast7',
      'movie_id': 'irishman',
      'actor_name': 'Al Pacino',
      'role_name': 'Jimmy Hoffa',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/fMDFeVf0pjopTJbyRSLFwNDm8Wr.jpg',
    },
  ],
  'joker': [
    {
      'id': 'cast8',
      'movie_id': 'joker',
      'actor_name': 'Joaquin Phoenix',
      'role_name': 'Arthur Fleck',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/kWqDxfY3RnSkCRKqb1JQ4V4YQMC.jpg',
    },
    {
      'id': 'cast9',
      'movie_id': 'joker',
      'actor_name': 'Zazie Beetz',
      'role_name': 'Sophie Dumond',
      'avatar_url':
          'https://image.tmdb.org/t/p/w185/2MiGeg7hRvr7LXzGwaZMigbtIcP.jpg',
    },
  ],
};
