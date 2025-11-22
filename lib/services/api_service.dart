import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  final String _apiKey = 'trilogy'; 
  final String _baseUrl = 'http://www.omdbapi.com/';

  Future<List<Movie>> searchMovies(String query, int page) async {
    final response = await http.get(Uri.parse('$_baseUrl?apikey=$_apiKey&s=$query&page=$page'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['Response'] == 'True') {
        final List results = data['Search'];
        return results.map((e) => Movie.fromJson(e)).toList();
      } else {
        throw Exception(data['Error']);
      }
    } else {
      throw Exception('Failed to load movies');
    }
  }

  Future<MovieDetail> getMovieDetail(String imdbID) async {
    final response = await http.get(Uri.parse('$_baseUrl?apikey=$_apiKey&i=$imdbID'));

    if (response.statusCode == 200) {
      return MovieDetail.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load details');
    }
  }
}