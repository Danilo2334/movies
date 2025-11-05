class Movie {
  final String id;
  final String title;
  final int? year;
  final String? type;
  final String? duration;
  final String? director;
  final String? synopsis;
  final String? posterUrl;
  final String? genres;
  final double? rating;

  Movie({
    required this.id,
    required this.title,
    this.year,
    this.type,
    this.duration,
    this.director,
    this.synopsis,
    this.posterUrl,
    this.genres,
    this.rating,
  });

  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'] as String,
      title: map['title'] ?? '',
      year: map['year'],
      type: map['type'],
      duration: map['duration'],
      director: map['director'],
      synopsis: map['synopsis'],
      posterUrl: map['poster_url'],
      genres: map['genres'],
      rating: map['rating'] != null ? (map['rating'] as num).toDouble() : null,
    );
  }
}
