import 'package:flutter/material.dart';

import 'package:cinetrack/core/theme/app_theme.dart';

/// A subscription preview only. No payment details are collected and no plan
/// entitlement is granted until a billing backend is integrated.
class PlansScreen extends StatefulWidget {
  const PlansScreen({super.key});

  @override
  State<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends State<PlansScreen> {
  bool _annualBilling = true;

  void _showPreviewNotice() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Premium preview'),
        content: const Text(
          'This is a plan preview only. Payments and Premium access will be '
          'available after billing is connected.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final premiumPrice = _annualBilling ? '₱999 / year' : '₱149 / month';
    final premiumCaption = _annualBilling
        ? 'Equivalent to ₱83 / month'
        : 'Cancel anytime';

    return Scaffold(
      appBar: AppBar(title: const Text('Plans & subscription')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.cardRadius),
              gradient: const LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFF9575CD)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.workspace_premium_rounded, color: Colors.amber, size: 34),
                SizedBox(height: 14),
                Text(
                  'Make movie night easier',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Compare plans and choose the experience that fits you.',
                  style: TextStyle(color: Color(0xFFEDE7F6)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Choose your billing',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Monthly')),
              ButtonSegment(value: true, label: Text('Annual · Save 44%')),
            ],
            selected: {_annualBilling},
            onSelectionChanged: (selection) {
              setState(() => _annualBilling = selection.first);
            },
          ),
          const SizedBox(height: 20),
          _PlanCard(
            title: 'Free',
            price: '₱0',
            caption: 'Always free',
            icon: Icons.movie_outlined,
            features: const [
              'Discover trending and popular movies',
              'Save a personal watchlist and favorites',
              'Watch trailers in the app',
            ],
          ),
          const SizedBox(height: 14),
          _PlanCard(
            title: 'CineTrack Premium',
            price: premiumPrice,
            caption: premiumCaption,
            icon: Icons.workspace_premium_rounded,
            highlighted: true,
            badge: 'MOST POPULAR',
            features: const [
              'Everything in Free',
              'Advanced recommendations and collection insights',
              'Early access to offline downloads when released',
            ],
            action: FilledButton(
              onPressed: _showPreviewNotice,
              child: const Text('Preview Premium'),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'No payment is collected in this preview. Real subscriptions will '
            'be added with secure app-store or payment-provider billing.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).hintColor,
                ),
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String caption;
  final IconData icon;
  final List<String> features;
  final bool highlighted;
  final String? badge;
  final Widget? action;

  const _PlanCard({
    required this.title,
    required this.price,
    required this.caption,
    required this.icon,
    required this.features,
    this.highlighted = false,
    this.badge,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        side: highlighted ? BorderSide(color: primary, width: 2) : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: highlighted ? primary : null),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                if (badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      badge!,
                      style: TextStyle(
                        color: primary,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              price,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 2),
            Text(caption, style: TextStyle(color: Theme.of(context).hintColor)),
            const SizedBox(height: 16),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Icon(Icons.check_circle_rounded, color: primary, size: 18),
                    const SizedBox(width: 10),
                    Expanded(child: Text(feature)),
                  ],
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: 6),
              SizedBox(width: double.infinity, child: action),
            ],
          ],
        ),
      ),
    );
  }
}
