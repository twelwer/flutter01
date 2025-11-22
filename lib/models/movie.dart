class Movie {
  final String title;
  final String year;
  final String poster;
  final String imdbID;

  Movie({required this.title, required this.year, required this.poster, required this.imdbID});

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? 'Unknown',
      year: json['Year'] ?? 'Unknown',
      poster: json['Poster'] != 'N/A' ? json['Poster'] : 'https://via.placeholder.com/300',
      imdbID: json['imdbID'] ?? '',
    );
  }
}

class MovieDetail {
  final String title;
  final String year;
  final String poster;
  final String plot;
  final String genre;
  final String released;
  final String imdbRating;

  MovieDetail({
    required this.title,
    required this.year,
    required this.poster,
    required this.plot,
    required this.genre,
    required this.released,
    required this.imdbRating,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json) {
    return MovieDetail(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      poster: json['Poster'] != 'N/A' ? json['Poster'] : 'https://via.placeholder.com/300',
      plot: json['Plot'] ?? 'No description',
      genre: json['Genre'] ?? '',
      released: json['Released'] ?? '',
      imdbRating: json['imdbRating'] ?? '0.0',
    );
  }
}