import 'package:flutter/material.dart';

import '../data/movies_repository.dart';
import '../models/movie.dart';
import '../models/movie_cast.dart';
import 'widgets/cast_avatar.dart';

class MovieDetailScreen extends StatefulWidget {
  static const routeName = '/movie-detail';
  final String movieId;
  const MovieDetailScreen({super.key, required this.movieId});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final MoviesRepository _repo = MoviesRepository();
  Movie? _movie;
  List<MovieCast> _cast = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadMovie();
  }

  Future<void> _loadMovie() async {
    final movie = await _repo.getMovieById(widget.movieId);
    final cast = await _repo.getCastByMovie(widget.movieId);
    setState(() {
      _movie = movie;
      _cast = cast;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final movie = _movie;

    return Scaffold(
      backgroundColor: Colors.white,
      body: _loading || movie == null
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                SizedBox(
                  height: size.height * 0.45,
                  width: size.width,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      movie.posterUrl != null
                          ? Image.network(
                              movie.posterUrl!,
                              fit: BoxFit.cover,
                            )
                          : Container(color: const Color(0xFF1C2340)),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.35),
                              Colors.black.withOpacity(0.05),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 40),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: CircleAvatar(
                            backgroundColor: Colors.white,
                            child: IconButton(
                              icon: const Icon(
                                Icons.arrow_back,
                                color: Color(0xFF1C2340),
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 200),
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 24,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 8),
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        movie.title.toUpperCase(),
                                        style: const TextStyle(
                                          fontSize: 26,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.5,
                                          color: Color(0xFF1C2340),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      if (movie.rating != null)
                                        _buildRatingRow(movie.rating!),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD233),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Text(
                                    'IMDb',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                _InfoTile(
                                  label: 'Year',
                                  value:
                                      movie.year != null ? '${movie.year}' : '-',
                                ),
                                _InfoTile(
                                  label: 'Type',
                                  value: movie.type ?? '-',
                                ),
                                _InfoTile(
                                  label: 'Hour',
                                  value: movie.duration ?? '-',
                                ),
                                _InfoTile(
                                  label: 'Director',
                                  value: movie.director ?? '-',
                                  isLast: true,
                                ),
                              ],
                            ),
                            const SizedBox(height: 22),
                            const Text(
                              'Plot Summary',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Color(0xFF1C2340),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie.synopsis ?? 'No description available.',
                              style: const TextStyle(
                                color: Color(0xFF8891A5),
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 18),
                            if (movie.genres != null)
                              Wrap(
                                spacing: 12,
                                runSpacing: 10,
                                children: movie.genres!
                                    .split(',')
                                    .map(
                                      (g) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF1F2F8),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          g.trim(),
                                          style: const TextStyle(
                                            color: Color(0xFF8891A5),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            const SizedBox(height: 24),
                            const Text(
                              'Cast',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Color(0xFF1C2340),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 120,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                physics: const BouncingScrollPhysics(),
                                itemCount: _cast.length,
                                itemBuilder: (ctx, i) =>
                                    CastAvatar(cast: _cast[i]),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                )
              ],
            ),
    );
  }

  Widget _buildRatingRow(double rating) {
    const maxStars = 5;
    final int fullStars = rating.floor();
    final bool hasHalf = (rating - fullStars) >= 0.5;
    return Row(
      children: [
        ...List.generate(maxStars, (index) {
          if (index < fullStars) {
            return const Icon(
              Icons.star,
              color: Color(0xFFFFD233),
              size: 18,
            );
          }
          if (index == fullStars && hasHalf) {
            return const Icon(
              Icons.star_half,
              color: Color(0xFFFFD233),
              size: 18,
            );
          }
          return const Icon(
            Icons.star_outline,
            color: Color(0xFFFFD233),
            size: 18,
          );
        }),
        const SizedBox(width: 8),
        Text(
          rating.toStringAsFixed(1),
          style: const TextStyle(
            color: Color(0xFF1C2340),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;
  final bool isLast;
  const _InfoTile({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: isLast ? 0 : 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F4F8),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF9AA2B5),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: Color(0xFF242C47),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
