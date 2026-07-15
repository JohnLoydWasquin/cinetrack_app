import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Your privacy',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          const _PolicySection(
            title: 'Account information',
            body:
                'CineTrack uses your email address and display name to create and manage your account.',
          ),
          const _PolicySection(
            title: 'Your collection',
            body:
                'Movies you add to your watchlist or favourites are stored with your account so your collection is available when you sign in.',
          ),
          const _PolicySection(
            title: 'Movie data',
            body:
                'Movie details, images, and trailers are requested from TMDB to provide the discovery experience.',
          ),
          const _PolicySection(
            title: 'Your choices',
            body:
                'You can remove films from your collection at any time. For account assistance, contact the app administrator.',
          ),
        ],
      ),
    );
  }
}

class _PolicySection extends StatelessWidget {
  final String title;
  final String body;

  const _PolicySection({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(body, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
