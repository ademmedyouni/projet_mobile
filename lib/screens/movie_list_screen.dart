import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/movie_model.dart';
import '../services/movie_service.dart';
import '../widgets/movie_card.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  late Future<List<MovieModel>> _moviesFuture;
  final TextEditingController _searchController = TextEditingController();
  String _currentQuery = '';

  @override
  void initState() {
    super.initState();
    _moviesFuture = Provider.of<MovieService>(context, listen: false).fetchPopularMovies();
  }

  void _searchMovies(String query) {
    setState(() {
      _currentQuery = query;
      _moviesFuture = Provider.of<MovieService>(context, listen: false).searchMovies(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1A1D29),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Rechercher un film...',
                  hintStyle: const TextStyle(color: Color(0xFF6D7186)),
                  prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFFE50914)),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                    icon: const Icon(Icons.clear_rounded, color: Color(0xFF6D7186)),
                    onPressed: () {
                      _searchController.clear();
                      _searchMovies('');
                    },
                  )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFF212533),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE50914), width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
                style: const TextStyle(color: Colors.white),
                onSubmitted: _searchMovies,
              ),
            ],
          ),
        ),

        // Movies Grid
        Expanded(
          child: Container(
            color: const Color(0xFF0C0F14),
            child: FutureBuilder<List<MovieModel>>(
              future: _moviesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(
                          color: Color(0xFFE50914),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _currentQuery.isEmpty
                              ? 'Chargement des films populaires...'
                              : 'Recherche en cours...',
                          style: const TextStyle(
                            color: Color(0xFF8A8DAA),
                          ),
                        ),
                      ],
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          size: 64,
                          color: Color(0xFFE50914),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Erreur: ${snapshot.error}',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _moviesFuture = Provider.of<MovieService>(context, listen: false)
                                  .fetchPopularMovies();
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE50914),
                          ),
                          child: const Text('Réessayer'),
                        ),
                      ],
                    ),
                  );
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.search_off_rounded,
                          size: 64,
                          color: Color(0xFF6D7186),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _currentQuery.isEmpty
                              ? 'Aucun film populaire trouvé.'
                              : 'Aucun résultat pour "$_currentQuery".',
                          style: const TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Essayez une recherche différente',
                          style: TextStyle(color: Color(0xFF8A8DAA)),
                        ),
                      ],
                    ),
                  );
                } else {
                  return GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.6,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      return MovieCard(movie: snapshot.data![index]);
                    },
                  );
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}