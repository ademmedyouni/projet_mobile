import 'package:flutter/material.dart';
import 'admin_movie_tab.dart';
import 'admin_user_tab.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFF0C0F14),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1A1D29),
          elevation: 2,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF5C518), Color(0xFFFFD700)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.admin_panel_settings_rounded,
                  size: 20,
                  color: Color(0xFF0C0F14),
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Administration',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          bottom: TabBar(
            tabs: [
              Tab(
                icon: const Icon(Icons.movie_creation_rounded),
                text: 'Ajouter Film',
              ),
              Tab(
                icon: const Icon(Icons.people_alt_rounded),
                text: 'Gérer Utilisateurs',
              ),
            ],
            labelColor: const Color(0xFFF5C518),
            unselectedLabelColor: const Color(0xFF6D7186),
            indicatorColor: const Color(0xFFF5C518),
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: const TabBarView(
          children: [
            AdminMovieTab(),
            AdminUserTab(),
          ],
        ),
      ),
    );
  }
}