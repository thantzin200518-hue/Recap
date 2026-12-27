class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.genre,
    required this.rating,
    required this.posterUrl,
    required this.synopsis,
    this.duration = '8 min recap',
  });

  final String id;
  final String title;
  final int year;
  final String genre;
  final double rating;
  final String posterUrl;
  final String synopsis;
  final String duration;
}

const demoMovies = <Movie>[
  Movie(
    id: 'arrival-demo',
    title: 'Arrival',
    year: 2016,
    genre: 'Sci-Fi',
    rating: 7.9,
    posterUrl: 'https://image.tmdb.org/t/p/w500/x2FJsf1ElT3qE9b1t3W3o9y7f4.jpg',
    synopsis: 'A linguist is recruited to communicate with mysterious visitors. This demo synopsis is placeholder content.',
  ),
  Movie(
    id: 'inception-demo',
    title: 'Inception',
    year: 2010,
    genre: 'Sci-Fi / Thriller',
    rating: 8.8,
    posterUrl: 'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
    synopsis: 'A skilled thief enters dreams to perform an unusual mission. This demo synopsis is placeholder content.',
  ),
  Movie(
    id: 'dark-knight-demo',
    title: 'The Dark Knight',
    year: 2008,
    genre: 'Action / Crime',
    rating: 9.0,
    posterUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
    synopsis: 'A masked hero faces a dangerous criminal mastermind whose actions challenge the city. This demo synopsis is placeholder content.',
  ),
  Movie(
    id: 'interstellar-demo',
    title: 'Interstellar',
    year: 2014,
    genre: 'Adventure / Sci-Fi',
    rating: 8.7,
    posterUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6M.jpg',
    synopsis: 'Explorers travel beyond Earth in search of a future for humanity. This demo synopsis is placeholder content.',
  ),
];
