import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../main.dart';
import '../models/movie.dart';
import '../services/auth_service.dart';
import '../services/user_data_service.dart';
import 'auth_screen.dart';
import 'movie_details_screen.dart';
import 'search_screen.dart';
import 'watchlist_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;
  final Set<String> _saved = {};
  final _data = UserDataService();

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    try {
      final saved = await _data.getWatchlist();
      if (mounted) setState(() { _saved..clear()..addAll(saved); });
    } catch (e) { debugPrint('Watchlist load failed: $e'); }
  }

  Future<void> _toggleSaved(Movie movie) async {
    setState(() {
      if (_saved.contains(movie.id)) { _saved.remove(movie.id); }
      else { _saved.add(movie.id); }
    });
    try {
      if (_saved.contains(movie.id)) { await _data.saveToWatchlist(movie.id); }
      else { await _data.removeFromWatchlist(movie.id); }
    } catch (e) { debugPrint('Watchlist save failed: $e'); }
  }

  void _openMovie(Movie movie) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => MovieDetailsScreen(
      movie: movie,
      isSaved: _saved.contains(movie.id),
      onSave: () => _toggleSaved(movie),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(),
      SearchScreen(onMovieTap: _openMovie),
      WatchlistScreen(savedMovies: demoMovies.where((m) => _saved.contains(m.id)).toList(), onMovieTap: _openMovie),
      const SettingsScreen(),
    ];
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF15151B),
        indicatorColor: const Color(0x44E50914),
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'My List'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _homeContent() {
    final featured = demoMovies[1];
    return CustomScrollView(slivers: [
      SliverAppBar(pinned: true, title: const Text('CINE RECAP', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2)),
        actions: [
          IconButton(onPressed: () => setState(() => _tab = 1), icon: const Icon(Icons.search)),
          IconButton(onPressed: _accountAction, icon: const Icon(Icons.account_circle_outlined)),
        ]),
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('YOUR NEXT STORY STARTS HERE', style: TextStyle(color: Colors.white60, fontSize: 11, letterSpacing: 1.4)),
          const SizedBox(height: 12),
          ClipRRect(borderRadius: BorderRadius.circular(18), child: Stack(alignment: Alignment.bottomLeft, children: [
            Image.network(featured.posterUrl, height: 300, width: double.infinity, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(height: 300, color: const Color(0xFF292932), child: const Center(child: Icon(Icons.movie, size: 70)))),
            Container(height: 300, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black87]))),
            Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              const Chip(label: Text('FEATURED RECAP'), backgroundColor: Color(0xFFE50914), labelStyle: TextStyle(color: Colors.white)),
              Text(featured.title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              Text('${featured.year} • ${featured.genre} • ${featured.duration}', style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),
              FilledButton.icon(onPressed: () => _openMovie(featured), icon: const Icon(Icons.play_arrow), label: const Text('Watch Recap')),
            ])),
          ])),
          const SizedBox(height: 24),
          _sectionTitle('Trending Recaps'),
          const SizedBox(height: 12),
          SizedBox(height: 210, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: demoMovies.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => _posterCard(demoMovies[i]))),
          const SizedBox(height: 24),
          _sectionTitle('Explore Categories'),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: ['Action', 'Sci-Fi', 'Thriller', 'Horror', 'Drama', 'Comedy']
            .map((e) => ActionChip(label: Text(e), onPressed: () => setState(() => _tab = 1))).toList()),
          const SizedBox(height: 24),
          _sectionTitle('Latest Stories'),
          const SizedBox(height: 12),
          ...demoMovies.reversed.map((m) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(m.posterUrl, width: 58, height: 78, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(width: 58, height: 78, color: Colors.white12, child: const Icon(Icons.movie)))),
            title: Text(m.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${m.year} • ${m.genre}'), trailing: const Icon(Icons.chevron_right), onTap: () => _openMovie(m))),
        ]),
      )),
    ]);
  }

  Future<void> _accountAction() async {
    if (!firebaseReady) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Configure Firebase to enable accounts. Demo mode is available.')));
      return;
    }
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      await Navigator.push(context, MaterialPageRoute(builder: (_) => const AuthScreen()));
    } else {
      await showModalBottomSheet(context: context, builder: (ctx) => SafeArea(child: ListTile(
        leading: const Icon(Icons.logout), title: const Text('Sign out'),
        onTap: () async { await AuthService().signOut(); if (ctx.mounted) Navigator.pop(ctx); },
      )));
    }
  }

  Widget _sectionTitle(String title) => Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
  Widget _posterCard(Movie movie) => GestureDetector(onTap: () => _openMovie(movie),
    child: SizedBox(width: 125, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(movie.posterUrl, width: 125, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(width: 125, color: Colors.white12, child: const Icon(Icons.movie, size: 40))))),
      const SizedBox(height: 7),
      Text(movie.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
      Text('★ ${movie.rating} • ${movie.year}', style: const TextStyle(color: Colors.white60, fontSize: 12)),
    ])));
}
