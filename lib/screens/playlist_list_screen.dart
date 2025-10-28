import 'package:flutter/material.dart';
import 'package:musicstreamingapp/songs.dart';

class PlaylistListScreen extends StatelessWidget {
  final List<String> playlists = ['Telugu', 'Hindi', 'Tamil', 'English'];

  PlaylistListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Playlists',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView.builder(
          itemCount: playlists.length,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 100),
          itemBuilder: (context, index) {
            return _buildPlaylistCard(context, playlists[index], index);
          },
        ),
      ),
    );
  }

  Widget _buildPlaylistCard(BuildContext context, String name, int index) {
    final List<Color> playlistColors = [
      Colors.purpleAccent,
      Colors.orangeAccent,
      Colors.greenAccent,
      Colors.pinkAccent,
    ];

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SongsScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: playlistColors[index % playlistColors.length].withOpacity(0.8),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.25),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 20,
          ),
          leading: CircleAvatar(
            radius: 28,
            // ignore: deprecated_member_use
            backgroundColor: Colors.white.withOpacity(0.9),
            child: const Icon(
              Icons.music_note_rounded,
              color: Colors.deepPurple,
              size: 28,
            ),
          ),
          title: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 18,
              letterSpacing: 0.5,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
