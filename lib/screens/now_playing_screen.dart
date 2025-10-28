import 'package:flutter/material.dart' show AppBar, BuildContext, Center, Column, Icon, IconButton, Icons, MainAxisAlignment, Row, Scaffold, SizedBox, StatelessWidget, Text, TextStyle, Widget;

class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Now Playing')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.music_note, size: 100),
            SizedBox(height: 20),
            Text('Song Title', style: TextStyle(fontSize: 24)),
            Text('Artist Name'),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: Icon(Icons.skip_previous), onPressed: () {}),
                IconButton(icon: Icon(Icons.play_arrow), onPressed: () {}),
                IconButton(icon: Icon(Icons.skip_next), onPressed: () {}),
              ],
            )
          ],
        ),
      ),
    );
  }
}
