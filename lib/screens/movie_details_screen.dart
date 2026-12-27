import 'package:flutter/material.dart';
import '../models/movie.dart';
import 'recap_screen.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key, required this.movie, required this.isSaved, required this.onSave});
  final Movie movie;
  final bool isSaved;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(expandedHeight: 360, pinned: true, actions: [
          IconButton(onPressed: onSave, icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border)),
        ], flexibleSpace: FlexibleSpaceBar(
          title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold, shadows: [Shadow(color: Colors.black, blurRadius: 8)])),
          background: Stack(fit: StackFit.expand, children: [
            Image.network(movie.posterUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.black26, child: const Icon(Icons.movie, size: 80))),
            const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Color(0xFF0B0B0F)]))),
          ]),
        )),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${movie.year}  •  ${movie.genre}  •  ★ ${movie.rating}', style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 18),
          const Text('About this story', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(movie.synopsis, style: const TextStyle(height: 1.6, color: Colors.white70)),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, child: FilledButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecapScreen(movie: movie))),
            icon: const Icon(Icons.auto_awesome), label: const Text('Read AI Recap'),
          )),
          const SizedBox(height: 12),
          const Text('Recap language: Myanmar / English', style: TextStyle(color: Colors.white54)),
        ]))),
      ]),
    );
  }
}
