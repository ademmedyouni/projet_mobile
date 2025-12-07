//user_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class UserService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _collection = 'users';

  // Create or update user profile in Firestore
  Future<void> saveUser(UserModel user) async {
    await _db.collection(_collection).doc(user.uid).set(user.toMap());
  }

  // Get user profile from Firestore
  Stream<UserModel> streamUser(String uid) {
    return _db.collection(_collection).doc(uid).snapshots().map((snapshot) {
      return UserModel.fromFirestore(snapshot);
    });
  }

  // Get a single user profile (useful for matching)
  Future<UserModel?> getUser(String uid) async {
    final doc = await _db.collection(_collection).doc(uid).get();
    if (doc.exists) {
      return UserModel.fromFirestore(doc);
    }
    return null;
  }

  // Check if there are any users in the database (for admin assignment)
  Future<bool> isFirstUser() async {
    final snapshot = await _db.collection(_collection).limit(1).get();
    return snapshot.docs.isEmpty;
  }

  // Get all active users (for matching and admin view)
  Stream<List<UserModel>> streamAllActiveUsers() {
    return _db.collection(_collection)
        .where('isActive', isEqualTo: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList());
  }

  // Deactivate a user (Admin feature)
  Future<void> deactivateUser(String uid) async {
    await _db.collection(_collection).doc(uid).update({'isActive': false});
  }

  // Update a user's favorite movie list
  Future<void> updateFavoriteMovies(String uid, List<int> movieIds) async {
    await _db.collection(_collection).doc(uid).update({'favoriteMovieIds': movieIds});
  }
}
