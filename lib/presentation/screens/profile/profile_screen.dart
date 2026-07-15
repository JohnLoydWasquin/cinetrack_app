import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:cinetrack/core/routes/app_routes.dart';
import 'package:cinetrack/core/theme/app_theme.dart';
import 'package:cinetrack/core/utils/load_status.dart';
import 'package:cinetrack/presentation/providers/auth_provider.dart';
import 'package:cinetrack/presentation/providers/favorites_provider.dart';
import 'package:cinetrack/presentation/providers/theme_provider.dart';
import 'package:cinetrack/presentation/providers/watchlist_provider.dart';
import 'package:cinetrack/presentation/widgets/profile_tile.dart';

/// Account hub for a signed-in CineTrack member. It keeps the useful movie
/// collection information, appearance preference, legal links, and sign-out
/// action together instead of presenting another placeholder tab.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          context.read<AuthProvider>().status != AuthStatus.authenticated) {
        return;
      }
      context.read<WatchlistProvider>().loadWatchlist();
      context.read<FavoritesProvider>().loadFavorites();
    });
  }

  Future<void> _signOut() async {
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You will need to log in to access your collection.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );

    if (shouldSignOut != true || !mounted) return;

    await context.read<AuthProvider>().logout();
    if (!mounted) return;
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    final watchlist = context.watch<WatchlistProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final theme = context.watch<ThemeProvider>();

    if (user == null) {
      return const SafeArea(
        child: Center(child: Text('Sign in to view your profile.')),
      );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text('Profile', style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          )),
          const SizedBox(height: 18),
          _ProfileHeader(
            initials: user.initials,
            name: user.name,
            email: user.email,
            joinedDate: user.joinedDate,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _CollectionStat(
                  icon: Icons.bookmark_rounded,
                  label: 'Watchlist',
                  value: _countLabel(watchlist.status, watchlist.movies.length),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _CollectionStat(
                  icon: Icons.favorite_rounded,
                  label: 'Favorites',
                  value: _countLabel(favorites.status, favorites.movies.length),
                  color: Colors.pink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          _Section(
            title: 'Membership',
            child: ProfileTile(
              icon: Icons.workspace_premium_rounded,
              title: 'CineTrack Premium',
              subtitle: 'Compare plans and member benefits',
              onTap: () => Navigator.pushNamed(context, AppRoutes.plans),
              iconColor: AppTheme.secondaryColor,
            ),
          ),
          const SizedBox(height: 20),
          _Section(
            title: 'Preferences',
            child: ProfileTile(
              icon: theme.isDarkMode
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded,
              title: 'Dark mode',
              subtitle: theme.isDarkMode ? 'On' : 'Off',
              trailing: Switch(
                value: theme.isDarkMode,
                onChanged: context.read<ThemeProvider>().toggleDarkMode,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _Section(
            title: 'About CineTrack',
            child: Column(
              children: [
                ProfileTile(
                  icon: Icons.info_outline_rounded,
                  title: 'About the app',
                  subtitle: 'Version 1.0.0',
                  onTap: () => Navigator.pushNamed(context, AppRoutes.about),
                ),
                const Divider(height: 1),
                ProfileTile(
                  icon: Icons.privacy_tip_outlined,
                  title: 'Privacy policy',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.privacyPolicy),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          OutlinedButton.icon(
            onPressed: _signOut,
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Sign out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
              side: BorderSide(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  String _countLabel(LoadStatus status, int count) {
    return status == LoadStatus.loading || status == LoadStatus.initial
        ? '—'
        : count.toString();
  }
}

class _ProfileHeader extends StatelessWidget {
  final String initials;
  final String name;
  final String email;
  final DateTime joinedDate;

  const _ProfileHeader({
    required this.initials,
    required this.name,
    required this.email,
    required this.joinedDate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            Theme.of(context).colorScheme.primaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 31,
            backgroundColor: Colors.white.withValues(alpha: 0.22),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  email,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.82)),
                ),
                const SizedBox(height: 8),
                Text(
                  'Member since ${DateFormat.yMMMM().format(joinedDate)}',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CollectionStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  const _CollectionStat({
    required this.icon,
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final accent = color ?? Theme.of(context).colorScheme.primary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: accent),
            const SizedBox(height: 14),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;

  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        Card(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: child)),
      ],
    );
  }
}
