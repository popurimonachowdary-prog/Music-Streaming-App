import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() => runApp(MaterialApp(home: AudioTest()));


class AudioTest extends StatefulWidget {
  const AudioTest({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AudioTestState createState() => _AudioTestState();
}

class _AudioTestState extends State<AudioTest> {
  final player = AudioPlayer();

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: Text('Play Test Song'),
          onPressed: () async {
            await player.setUrl("https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3");
            player.play();
          },
        ),
      ),
    );
  }
}
