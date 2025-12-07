import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String firstName;
  final String lastName;
  final int age;
  final String photoUrl;
  final List<int> favoriteMovieIds; // List of TMDb movie IDs
  final bool isAdmin;
  final bool isActive;

  UserModel({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.photoUrl,
    this.favoriteMovieIds = const [],
    this.isAdmin = false,
    this.isActive = true,
  });

  // Factory constructor to create a UserModel from a Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      firstName: data['firstName'] ?? '',
      lastName: data['lastName'] ?? '',
      age: data['age'] ?? 0,
      photoUrl: data['photoUrl'] ?? '',
      favoriteMovieIds: List<int>.from(data['favoriteMovieIds'] ?? []),
      isAdmin: data['isAdmin'] ?? false,
      isActive: data['isActive'] ?? true,
    );
  }

  // Convert UserModel to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'age': age,
      'photoUrl': photoUrl,
      'favoriteMovieIds': favoriteMovieIds,
      'isAdmin': isAdmin,
      'isActive': isActive,
    };
  }

  // Method to create a new instance with updated favorite list
  UserModel copyWith({
    List<int>? favoriteMovieIds,
  }) {
    return UserModel(
      uid: uid,
      firstName: firstName,
      lastName: lastName,
      age: age,
      photoUrl: photoUrl,
      favoriteMovieIds: favoriteMovieIds ?? this.favoriteMovieIds,
      isAdmin: isAdmin,
      isActive: isActive,
    );
  }
}
