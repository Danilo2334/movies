class MovieCast {
  final String id;
  final String? movieId;
  final String actorName;
  final String? roleName;
  final String? avatarUrl;

  MovieCast({
    required this.id,
    this.movieId,
    required this.actorName,
    this.roleName,
    this.avatarUrl,
  });

  factory MovieCast.fromMap(Map<String, dynamic> map) {
    return MovieCast(
      id: map['id'] as String,
      movieId: map['movie_id'],
      actorName: map['actor_name'] ?? '',
      roleName: map['role_name'],
      avatarUrl: map['avatar_url'],
    );
  }
}
