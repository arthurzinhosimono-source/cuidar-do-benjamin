
import 'package:flutter/material.dart';

import 'screens/login_screen.dart';
import 'screens/pregnancy_tracker_screen.dart';
import 'screens/trending_topics_and_tips_screen.dart';
import 'screens/product_catalogue_screen.dart';
import 'screens/video_player_tips_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MamyPokoBR());
}

class MamyPokoBR extends StatelessWidget {
  const MamyPokoBR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MamyPoko BR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7138A8),
          primary: const Color(0xFF7138A8),
          secondary: const Color(0xFFFFA6C9),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF7138A8),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/pregnancy': (context) =>
            const PregnancyTrackerScreen(),
        '/tips': (context) =>
            const TrendingTopicsAndTipsScreen(),
        '/products': (context) =>
            const ProductCatalogueScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/video') {
          final video = settings.arguments as Map<String, String>;

          return MaterialPageRoute(
            builder: (context) => VideoPlayerTipsScreen(
              title: video['title']!,
              videoPath: video['video']!,
            ),
          );
        }

        return null;
      },
    );
  }
}
