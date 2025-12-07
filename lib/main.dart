//main.dart:
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

// Placeholder for user-generated Firebase options
import 'firebase_options.dart';

// Application-specific imports
import 'services/user_service.dart';
import 'services/movie_service.dart';
import 'services/match_service.dart';
import 'services/auth_service.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'providers/user_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // The user must replace the placeholder firebase_options.dart
  // with their own generated file.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    // This is expected to fail in the sandbox. The user will handle this.
    // In a real application, this would be a fatal error if not configured.
    print("Firebase initialization failed. Please ensure firebase_options.dart is correctly configured: $e");
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        Provider(create: (_) => UserService()),
        Provider(create: (_) => MovieService()),
        Provider(create: (_) => MatchService()),
        ChangeNotifierProvider(
          create: (context) => UserProvider(
            Provider.of<UserService>(context, listen: false),
          ),
        ),
        // Add other providers here (e.g., MovieService, UserService)
      ],
      child: const MovieMatchApp(),
    ),
  );
}

class MovieMatchApp extends StatelessWidget {
  const MovieMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Match App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: StreamBuilder(
        stream: Provider.of<AuthService>(context).authStateChanges,
        builder: (context, snapshot) {
          // 1. Show a loading screen while waiting for the initial state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          // 2. Check if the user is logged in
          if (snapshot.hasData) {
            return const HomeScreen();
          } else {
            return const AuthScreen();
          }
        },
      ),
    );
  }
}
