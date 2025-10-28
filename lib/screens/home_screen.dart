import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Home',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.music_note_rounded,
                  size: 100,
                  color: Colors.white,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Welcome to Music World 🎵",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                _buildNavButton(
                  context,
                  icon: Icons.playlist_play_rounded,
                  label: "Go to Playlists",
                  route: '/playlist_list',
                  color: Colors.purpleAccent,
                ),
                const SizedBox(height: 16),

                _buildNavButton(
                  context,
                  icon: Icons.search_rounded,
                  label: "Search Music",
                  route: '/search',
                  color: Colors.lightBlueAccent,
                ),
                const SizedBox(height: 16),

                _buildNavButton(
                  context,
                  icon: Icons.favorite_rounded,
                  label: "Favorites",
                  route: '/favorites',
                  color: Colors.pinkAccent,
                ),
                const SizedBox(height: 16),

                _buildNavButton(
                  context,
                  icon: Icons.person_rounded,
                  label: "Profile",
                  route: '/profile',
                  color: Colors.tealAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context,
      {required IconData icon,
      required String label,
      required String route,
      required Color color}) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pushNamed(context, route),
        icon: Icon(icon, color: Colors.white),
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        style: ElevatedButton.styleFrom(
          // ignore: deprecated_member_use
          backgroundColor: color.withOpacity(0.8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 6,
          shadowColor: Colors.black45,
        ),
      ),
    );
  }
}
