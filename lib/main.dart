import 'package:flutter/material.dart';
import 'features/movies/ui/movies_explore_screen.dart';
import 'features/movies/ui/movie_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFFF4F5A)),
        useMaterial3: true,
      ),
      routes: {
        '/': (_) => const MoviesExploreScreen(),
        MovieDetailScreen.routeName: (ctx) {
          final args = ModalRoute.of(ctx)!.settings.arguments as Map;
          return MovieDetailScreen(movieId: args['movieId'] as String);
        },
      },
    );
  }
}
