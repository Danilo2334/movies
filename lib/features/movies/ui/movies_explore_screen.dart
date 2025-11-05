import 'package:flutter/material.dart';

import '../data/movies_repository.dart';
import '../models/movie.dart';
import '../models/trailer.dart';
import 'widgets/day_chip.dart';
import 'widgets/movie_card.dart';
import 'widgets/search_bar_movies.dart';
import 'widgets/trailer_card.dart';

class MoviesExploreScreen extends StatefulWidget {
  const MoviesExploreScreen({super.key});

  @override
  State<MoviesExploreScreen> createState() => _MoviesExploreScreenState();
}

class _MoviesExploreScreenState extends State<MoviesExploreScreen> {
  final MoviesRepository _repo = MoviesRepository();
  List<Movie> _movies = [];
  List<Trailer> _trailers = [];
  bool _loading = true;
  int _selectedDay = 1;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final movies = await _repo.getTopMovies();
    final trailers = await _repo.getTrailers();
    setState(() {
      _movies = movies;
      _trailers = trailers;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MoviesSearchBar(),
                    const SizedBox(height: 28),
                    const Text(
                      'Explore',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF8891A5),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Top Movies',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1C2340),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 72,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        children: [
                          DayChip(
                            day: 'Th',
                            numDay: '15',
                            selected: _selectedDay == 0,
                            onTap: () => setState(() => _selectedDay = 0),
                          ),
                          DayChip(
                            day: 'Fri',
                            numDay: '16',
                            selected: _selectedDay == 1,
                            onTap: () => setState(() => _selectedDay = 1),
                          ),
                          DayChip(
                            day: 'Sat',
                            numDay: '17',
                            selected: _selectedDay == 2,
                            onTap: () => setState(() => _selectedDay = 2),
                          ),
                          DayChip(
                            day: 'Sun',
                            numDay: '18',
                            selected: _selectedDay == 3,
                            onTap: () => setState(() => _selectedDay = 3),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 260,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: _movies.length,
                        padding: const EdgeInsets.only(right: 24),
                        itemBuilder: (ctx, i) => MovieCard(movie: _movies[i]),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Trailers',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1C2340),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: _trailers.length,
                        padding: const EdgeInsets.only(right: 24),
                        itemBuilder: (ctx, i) =>
                            TrailerCard(trailer: _trailers[i]),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
