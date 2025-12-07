import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class UserProvider with ChangeNotifier {
  final UserService _userService;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  UserModel? _user;

  UserProvider(this._userService) {
    _auth.authStateChanges().listen((firebaseUser) {
      if (firebaseUser != null) {
        // Start streaming the user data from Firestore
        _userService.streamUser(firebaseUser.uid).listen((userModel) {
          _user = userModel;
          notifyListeners();
        });
      } else {
        _user = null;
        notifyListeners();
      }
    });
  }

  UserModel? get user => _user;
  bool get isAdmin => _user?.isAdmin ?? false;

  // Add a movie to the user's favorite list
  Future<void> addFavoriteMovie(int movieId) async {
    if (_user == null) return;
    if (!_user!.favoriteMovieIds.contains(movieId)) {
      final newFavorites = List<int>.from(_user!.favoriteMovieIds)..add(movieId);
      await _userService.updateFavoriteMovies(_user!.uid, newFavorites);
    }
  }

  // Remove a movie from the user's favorite list
  Future<void> removeFavoriteMovie(int movieId) async {
    if (_user == null) return;
    if (_user!.favoriteMovieIds.contains(movieId)) {
      final newFavorites = List<int>.from(_user!.favoriteMovieIds)..remove(movieId);
      await _userService.updateFavoriteMovies(_user!.uid, newFavorites);
    }
  }

  bool isFavorite(int movieId) {
    return _user?.favoriteMovieIds.contains(movieId) ?? false;
  }
}
