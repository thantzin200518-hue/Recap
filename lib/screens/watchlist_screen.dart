import 'package:flutter/material.dart';
import '../models/movie.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key, required this.savedMovies, required this.onMovieTap});
  final List<Movie> savedMovies;
  final ValueChanged<Movie> onMovieTap;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('My List')),
    body: savedMovies.isEmpty
      ? const Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.bookmark_border, size: 56, color: Colors.white38),
          SizedBox(height: 12),
          Text('Your list is empty', style: TextStyle(color: Colors.white70)),
          Text('Save movies to find them here.', style: TextStyle(color: Colors.white38)),
        ]))
      : ListView.builder(itemCount: savedMovies.length, itemBuilder: (_, i) {
          final m = savedMovies[i];
          return ListTile(title: Text(m.title), subtitle: Text('${m.year} • ${m.genre}'),
            leading: const Icon(Icons.movie), onTap: () => onMovieTap(m));
        }),
  );
}
