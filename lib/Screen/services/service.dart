import 'dart:convert';

import 'package:http/http.dart' as http;

class MovieService {
  Future<List<dynamic>> popularMovie() async {
    final header = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkNjQ0OGQ3YzY1ZTY0MDhlMDE0NjJiMDZhOWJjYzc0NyIsIm5iZiI6MTczNDM2MTQ1Mi42MzgsInN1YiI6IjY3NjA0MTZjMzQ0NzVlMTM0YzkyODIwNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.jME2KOnmcElVBg7LS_6uR50RvftpY_qdvKN8Itb1uGA',
      'accept': ' application/json'
    };
    final response = await http.get(
        Uri.parse(
            'https://api.themoviedb.org/3/movie/popular?language=en-US&page=1'),
        headers: header);

    if (response.statusCode == 200) {
      print(response.body.toString());
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception('Error tyying to load data');
    }
  }

  Future<List<dynamic>> topRatedMovie() async {
    final hearder = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkNjQ0OGQ3YzY1ZTY0MDhlMDE0NjJiMDZhOWJjYzc0NyIsIm5iZiI6MTczNDM2MTQ1Mi42MzgsInN1YiI6IjY3NjA0MTZjMzQ0NzVlMTM0YzkyODIwNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.jME2KOnmcElVBg7LS_6uR50RvftpY_qdvKN8Itb1uGA',
      'accept': 'application/json'
    };
    final response = await http.get(
        Uri.parse(
            'https://api.themoviedb.org/3/movie/top_rated?language=en-US&page=1'),
        headers: hearder);
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception('Error failed to load');
    }
  }

  Future<List<dynamic>> upcomingMovie() async {
    final header = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkNjQ0OGQ3YzY1ZTY0MDhlMDE0NjJiMDZhOWJjYzc0NyIsIm5iZiI6MTczNDM2MTQ1Mi42MzgsInN1YiI6IjY3NjA0MTZjMzQ0NzVlMTM0YzkyODIwNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.jME2KOnmcElVBg7LS_6uR50RvftpY_qdvKN8Itb1uGA',
      'accept': 'application/json'
    };

    final response = await http.get(
        Uri.parse(
            'https://api.themoviedb.org/3/movie/upcoming?language=en-US&page=1'),
        headers: header);
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception('Error Failed to load');
    }
  }

  Future<List<dynamic>> similarMovie(movieId) async {
    final header = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkNjQ0OGQ3YzY1ZTY0MDhlMDE0NjJiMDZhOWJjYzc0NyIsIm5iZiI6MTczNDM2MTQ1Mi42MzgsInN1YiI6IjY3NjA0MTZjMzQ0NzVlMTM0YzkyODIwNyIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.jME2KOnmcElVBg7LS_6uR50RvftpY_qdvKN8Itb1uGA',
      'accept': 'application/json'
    };
    final response = await http.get(
        Uri.parse(
            'https://api.themoviedb.org/3/movie/${movieId}/similar?language=en-US&page=1'),
        headers: header);

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception('Error loading data');
    }
  }
}
