import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _currentUser;

  User? get currentUser => _currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  AuthService() {
    _auth.authStateChanges().listen((User? user) {
      print('Auth state changed: ${user?.email}');
      _currentUser = user;
      notifyListeners();
    });
  }

  // Sign up with email and password
  Future<User?> signUp(String email, String password) async {
    try {
      print('Signing up: $email');
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      print('Sign up successful: ${result.user?.email}');
      _currentUser = result.user;
      notifyListeners();
      return _currentUser;
    } catch (e) {
      print('Sign up error: $e');
      rethrow; // IMPORTANT: Rethrow the error instead of returning null
    }
  }

  // Sign in with email and password
  Future<User?> signIn(String email, String password) async {
    try {
      print('Signing in: $email');
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      print('Sign in successful: ${result.user?.email}');
      _currentUser = result.user;
      notifyListeners();
      return _currentUser;
    } catch (e) {
      print('Sign in error: $e');
      rethrow; // IMPORTANT: Rethrow the error instead of returning null
    }
  }

  // Sign out
  Future<void> signOut() async {
    print('Signing out');
    await _auth.signOut();
    _currentUser = null;
    notifyListeners();
  }
}