import 'package:cloud_firestore/cloud_firestore.dart';

class MovieModel {
  final String id; // TMDb ID or Firestore document ID
  final String title;
  final String overview;
  final String posterPath;
  final String releaseDate;
  final double voteAverage;

  MovieModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.releaseDate,
    required this.voteAverage,
  });

  // Factory constructor to create a MovieModel from a TMDb API response map
  factory MovieModel.fromTMDbJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'].toString(),
      title: json['title'] ?? 'N/A',
      overview: json['overview'] ?? 'No overview available.',
      posterPath: json['poster_path'] ?? '',
      releaseDate: json['release_date'] ?? 'N/A',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
    );
  }

  // Factory constructor to create a MovieModel from a Firestore document
  factory MovieModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MovieModel(
      id: doc.id, // Using Firestore doc ID as the unique ID for admin-added movies
      title: data['title'] ?? 'N/A',
      overview: data['overview'] ?? 'No overview available.',
      posterPath: data['posterPath'] ?? '',
      releaseDate: data['releaseDate'] ?? 'N/A',
      voteAverage: (data['voteAverage'] as num?)?.toDouble() ?? 0.0,
    );
  }

  // Convert MovieModel to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'overview': overview,
      'posterPath': posterPath,
      'releaseDate': releaseDate,
      'voteAverage': voteAverage,
    };
  }
}
