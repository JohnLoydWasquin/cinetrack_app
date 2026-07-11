// lib/presentation/screens/main_navigation_shell.dart
//
// PURPOSE
// -------
// The actual destination of AppRoutes.home. Hosts the 5 main tabs (Home,
// Search, Watchlist, Favorites, Profile) in an IndexedStack — so
// switching tabs doesn't rebuild/re-fetch each screen from scratch — with
// AnimatedBottomNav driving which one is visible.

import 'package:flutter/material.dart';

import 'package:cinetrack/presentation/widgets/animated_bottom_nav.dart';
import 'package:cinetrack/presentation/screens/home/home_screen.dart';
import 'package:cinetrack/presentation/screens/search/search_screen.dart';
import 'package:cinetrack/presentation/screens/watchlist/watchlist_screen.dart';
import 'package:cinetrack/presentation/screens/favorites/favorites_screen.dart';
import 'package:cinetrack/presentation/screens/profile/profile_screen.dart';

class MainNavigationShell extends StatefulWidget {
  const MainNavigationShell({super.key});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _currentIndex = 0;

  static const List<Widget> _tabs = [
    HomeScreen(),
    SearchScreen(),
    WatchlistScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: AnimatedBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
