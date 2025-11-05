class Trailer {
  final String id;
  final String? movieId;
  final String? title;
  final String? thumbUrl;
  final String? videoUrl;

  Trailer({
    required this.id,
    this.movieId,
    this.title,
    this.thumbUrl,
    this.videoUrl,
  });

  factory Trailer.fromMap(Map<String, dynamic> map) {
    return Trailer(
      id: map['id'] as String,
      movieId: map['movie_id'],
      title: map['title'],
      thumbUrl: map['thumb_url'],
      videoUrl: map['video_url'],
    );
  }
}
