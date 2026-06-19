import 'package:flutter/material.dart';
import 'package:project_oceanlens/screens/login_screen.dart';
import 'package:project_oceanlens/services/auth_service.dart';
import '../theme/app_theme.dart';
import '../services/theme_service.dart';
import 'home_screen.dart';
import 'news_feed_screen.dart';
import 'topic_screen.dart';
import 'analysis_screen.dart';
import 'profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Rebuild the shell (and its tab screens) whenever the theme changes so
    // dark mode applies instantly. Children are intentionally non-const so
    // their build() re-runs and re-reads AppColors; their State is preserved.
    return ValueListenableBuilder<bool>(
      valueListenable: ThemeController.isDark,
      builder: (context, _, __) => _buildShell(),
    );
  }

  Widget _buildShell() {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(),
          NewsFeedScreen(),
          TopicScreen(),
          AnalysisScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          // profile
          if (i == 4){
            if (!AuthService.isLoggedIn){
              Navigator.push(
                context,

                MaterialPageRoute(
                  builder: (_) =>
                  const LoginScreen(),
                ),
              );

              return;
            }
          }

          setState(() {
            _currentIndex = i;
          });
        },
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.article_outlined), label: 'Berita'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Topik'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart_outlined), label: 'Analisis'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}
