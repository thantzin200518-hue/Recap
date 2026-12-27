import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'movie_details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.onMovieTap});
  final ValueChanged<Movie> onMovieTap;
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  @override
  Widget build(BuildContext context) {
    final results = demoMovies.where((m) => m.title.toLowerCase().contains(query.toLowerCase()) || m.genre.toLowerCase().contains(query.toLowerCase())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            hintText: 'Search movies or genres...',
            prefixIcon: const Icon(Icons.search),
            filled: true, fillColor: const Color(0xFF18181F),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 14),
        Expanded(child: results.isEmpty
          ? const Center(child: Text('No movies found.'))
          : ListView.builder(itemCount: results.length, itemBuilder: (_, i) {
              final m = results[i];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 6),
                leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(m.posterUrl, width: 54, height: 72, fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(width: 54, height: 72, color: Colors.white12, child: const Icon(Icons.movie)))),
                title: Text(m.title),
                subtitle: Text('${m.year} • ${m.genre}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => widget.onMovieTap(m),
              );
            })),
      ])),
    );
  }
}
