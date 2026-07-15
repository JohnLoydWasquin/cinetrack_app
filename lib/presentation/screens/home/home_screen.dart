// lib/presentation/screens/home/home_screen.dart
//
// PURPOSE
// -------
// The main landing tab. On first build, kicks off MovieProvider.loadHomeData()
// (all 4 TMDB lists fetched in parallel). Composed almost entirely of
// already-built pieces: FeaturedBanner + 4x MovieRail — this file mostly
// just lays them out and wires up pull-to-refresh.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/presentation/providers/auth_provider.dart';
import 'package:cinetrack/presentation/providers/movie_provider.dart';
import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/widgets/featured_banner.dart';
import 'package:cinetrack/presentation/widgets/movie_rail.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Runs after the first frame so it's safe to read providers here.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().loadHomeData();
      context.read<FavoritesProvider>().loadFavorites();
    });
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final movieProvider = context.watch<MovieProvider>();
    final userName = context.watch<AuthProvider>().currentUser?.name;
    final firstName = userName?.trim().split(RegExp(r'\s+')).first;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          firstName != null ? '${_greeting()}, $firstName' : _greeting(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            tooltip: 'Downloads',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Downloads will be available in a future update.'),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {},
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => context.read<MovieProvider>().loadHomeData(),
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const SizedBox(height: 8),
            FeaturedBanner(movies: movieProvider.trendingMovies),
            const SizedBox(height: 20),
            MovieRail(
              title: 'Trending This Week',
              movies: movieProvider.trendingMovies,
              status: movieProvider.trendingStatus,
              errorMessage: movieProvider.trendingError,
              onRetry: () => context.read<MovieProvider>().retryTrending(),
            ),
            MovieRail(
              title: 'Popular',
              movies: movieProvider.popularMovies,
              status: movieProvider.popularStatus,
              errorMessage: movieProvider.popularError,
              onRetry: () => context.read<MovieProvider>().retryPopular(),
            ),
            MovieRail(
              title: 'Upcoming',
              movies: movieProvider.upcomingMovies,
              status: movieProvider.upcomingStatus,
              errorMessage: movieProvider.upcomingError,
              onRetry: () => context.read<MovieProvider>().retryUpcoming(),
            ),
            MovieRail(
              title: 'Top Rated',
              movies: movieProvider.topRatedMovies,
              status: movieProvider.topRatedStatus,
              errorMessage: movieProvider.topRatedError,
              onRetry: () => context.read<MovieProvider>().retryTopRated(),
            ),
          ],
        ),
      ),
    );
  }
}
