import 'package:flutter/material.dart';

// Import your actual screen widgets.
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/playlist_list_screen.dart';
import 'screens/playlist_detail_screen.dart';
import 'screens/now_playing_screen.dart';
import 'screens/equalizer_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MusicApp());
}

class MusicApp extends StatelessWidget {
  const MusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Music App',
      theme: ThemeData.dark(),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        "/playlist_list": (context) => PlaylistListScreen(),
        '/playlist_detail': (context) => const PlaylistDetailScreen(),
        '/now_playing': (context) => const NowPlayingScreen(),
        '/equalizer': (context) => const EqualizerScreen(),
        '/search': (context) => const SearchScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
