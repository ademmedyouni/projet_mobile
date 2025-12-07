//movie_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/movie_model.dart';

class MovieService {
  // --- TMDb API Configuration ---
  // NOTE: The user must obtain their own API key from The Movie Database (TMDb)
  // and replace 'YOUR_TMDB_API_KEY' below.
  static const String _apiKey = 'a652d89d7565e8505d5b20af1775d281';
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _imageUrl = 'https://image.tmdb.org/t/p/w500';

  String getImageUrl(String path) => '$_imageUrl$path';

  // --- TMDb API Methods ---

  // Fetch popular movies from TMDb
  Future<List<MovieModel>> fetchPopularMovies() async {
    final url = Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey&language=fr-FR');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => MovieModel.fromTMDbJson(json)).toList();
    } else {
      // Handle API error
      print('Failed to load popular movies: ${response.statusCode}');
      return [];
    }
  }

  // Search movies on TMDb
  Future<List<MovieModel>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    final url = Uri.parse('$_baseUrl/search/movie?api_key=$_apiKey&language=fr-FR&query=$query');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> results = data['results'];
      return results.map((json) => MovieModel.fromTMDbJson(json)).toList();
    } else {
      print('Failed to search movies: ${response.statusCode}');
      return [];
    }
  }

  // --- Firestore Admin Movie Methods ---
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collection = 'admin_movies';

  // Add a movie to the admin database (for the admin feature)
  Future<void> addAdminMovie(MovieModel movie) async {
    // Use the movie title as a potential unique identifier or just let Firestore generate one
    await _db.collection(_collection).add(movie.toMap());
  }

  // Stream all admin-added movies
  Stream<List<MovieModel>> streamAdminMovies() {
    return _db.collection(_collection).snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => MovieModel.fromFirestore(doc)).toList());
  }
}
