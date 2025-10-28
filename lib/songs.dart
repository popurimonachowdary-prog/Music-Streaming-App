import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class SongsScreen extends StatefulWidget {
  final String playlistName;

  const SongsScreen({super.key, this.playlistName = "Songs"});

  @override
  // ignore: library_private_types_in_public_api
  _SongsScreenState createState() => _SongsScreenState();
}

class _SongsScreenState extends State<SongsScreen>
    with SingleTickerProviderStateMixin {
  final AudioPlayer _player = AudioPlayer();
  int _currentIndex = -1;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  late AnimationController _rotationController;

  final List<Map<String, String>> _songs = [
    {
      "title": "Naatu Naatu - RRR (Telugu)",
      "url": "assets/songs/song1.mp3",
    },
    {
      "title": "Tum Hi Ho - Aashiqui 2 (Hindi)",
      "url": "assets/songs/song2.mp3",
    },
    {
      "title": "Why This Kolaveri Di - Dhanush (Tamil)",
      "url": "assets/songs/song3.mp3",
    },
    {
      "title": "Shape of You - Ed Sheeran (English)",
      "url": "assets/songs/song4.mp3",
    },
    {
      "title": "Butta Bomma - Ala Vaikunthapurramuloo (Telugu)",
      "url": "assets/songs/song5.mp3",
    },
    {
      "title": "Kesariya - Brahmastra (Hindi)",
      "url": "assets/songs/song6.mp3",
    },
    {
      "title": "Vathi Coming - Master (Tamil)",
      "url": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3",
    },
    {
      "title": "Blinding Lights - The Weeknd (English)",
      "url": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-8.mp3",
    },
    {
      "title": "Oo Antava - Pushpa (Telugu)",
      "url": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-9.mp3",
    },
    {
      "title": "Perfect - Ed Sheeran (English)",
      "url": "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-10.mp3",
    },
  ];

  @override
  void initState() {
    super.initState();

    _rotationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 20))
          ..repeat();

    _player.durationStream.listen((d) {
      if (d != null) setState(() => _duration = d);
    });
    _player.positionStream.listen((p) {
      setState(() => _position = p);
    });

    _player.playingStream.listen((isPlaying) {
      if (isPlaying) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
    });
  }

  @override
  void dispose() {
    _player.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  void _playSong(int index) async {
    _currentIndex = index;
    final url = _songs[_currentIndex]['url'];
    if (url != null) {
      await _player.setUrl(url);
      _player.play();
      setState(() {});
    }
  }

  void _playNext() {
    if (_currentIndex + 1 < _songs.length) {
      _playSong(_currentIndex + 1);
    }
  }

  void _playPrevious() {
    if (_currentIndex - 1 >= 0) {
      _playSong(_currentIndex - 1);
    }
  }

  LinearGradient _getPlaylistGradient() {
    switch (widget.playlistName.toLowerCase()) {
      case "telugu":
        return const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]);
      case "hindi":
        return const LinearGradient(colors: [Color(0xFFFF512F), Color(0xFFF09819)]);
      case "tamil":
        return const LinearGradient(colors: [Color(0xFF00B09B), Color(0xFF96C93D)]);
      default:
        return const LinearGradient(colors: [Color(0xFF2193B0), Color(0xFF6DD5ED)]);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isPlaying = _player.playing && _currentIndex >= 0;
    double progress = _duration.inMilliseconds == 0
        ? 0
        : _position.inMilliseconds / _duration.inMilliseconds;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          '${widget.playlistName} Songs',
          style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: _getPlaylistGradient()),
        child: Column(
          children: [
            const SizedBox(height: 90),

            // 🎶 Animated placeholder circle (rotating disc)
            if (_currentIndex >= 0)
              RotationTransition(
                turns: _rotationController,
                child: Container(
                  height: 180,
                  width: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white70, width: 4),
                    gradient: const LinearGradient(
                      colors: [Colors.white24, Colors.white10],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.music_note_rounded,
                      color: Colors.white, size: 60),
                ),
              ),

            const SizedBox(height: 10),

            // 🎵 Song List
            Expanded(
              child: ListView.builder(
                itemCount: _songs.length,
                itemBuilder: (context, index) {
                  final song = _songs[index];
                  final isSelected = _currentIndex == index;
                  return GestureDetector(
                    onTap: () => _playSong(index),
                    child: Container(
                      margin:
                          const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            // ignore: deprecated_member_use
                            ? Colors.white.withOpacity(0.3)
                            // ignore: deprecated_member_use
                            : Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? Colors.white : Colors.white24,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.music_note_rounded,
                              color: Colors.white, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              song['title']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isSelected)
                            const Icon(Icons.equalizer_rounded,
                                color: Colors.white, size: 26),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 🎧 Player Controls + Progress
            if (_currentIndex >= 0)
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
                decoration: BoxDecoration(
                  // ignore: deprecated_member_use
                  color: Colors.black.withOpacity(0.75),
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(30)),
                  boxShadow: [
                    BoxShadow(
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 8,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _songs[_currentIndex]['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Slider(
                      value: progress,
                      activeColor: Colors.white,
                      inactiveColor: Colors.white30,
                      onChanged: (value) {
                        final newPos = _duration * value;
                        _player.seek(newPos);
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.skip_previous_rounded, size: 34),
                          color: Colors.white,
                          onPressed: _playPrevious,
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: IconButton(
                            icon: Icon(
                              isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              size: 34,
                              color: Colors.black87,
                            ),
                            onPressed: () {
                              if (isPlaying) {
                                _player.pause();
                              } else {
                                _player.play();
                              }
                              setState(() {});
                            },
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.skip_next_rounded, size: 34),
                          color: Colors.white,
                          onPressed: _playNext,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
