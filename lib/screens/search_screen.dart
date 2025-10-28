import 'package:flutter/material.dart';

/// Simple Song model
class Song {
  final String title;
  final String artist;
  const Song({required this.title, required this.artist});
}

/// Demo song list
final List<Song> demoSongs = [
  const Song(title: "Blinding Lights", artist: "The Weeknd"),
  const Song(title: "Levitating", artist: "Dua Lipa"),
  const Song(title: "Peaches", artist: "Justin Bieber"),
  const Song(title: "Save Your Tears", artist: "The Weeknd"),
];

/// Simple SongTile widget
class SongTile extends StatelessWidget {
  final Song song;
  const SongTile({super.key, required this.song});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.music_note, color: Colors.deepPurple),
      title: Text(song.title),
      subtitle: Text(song.artist),
      trailing: const Icon(Icons.play_arrow),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Playing "${song.title}"')),
        );
      },
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final results = demoSongs
        .where((s) => s.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            hintText: 'Search songs...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: results.isEmpty
          ? const Center(child: Text("No songs found"))
          : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                return SongTile(song: results[index]);
              },
            ),
    );
  }
}
