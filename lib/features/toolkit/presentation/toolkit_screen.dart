import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/surface_card.dart';

class ToolkitScreen extends StatelessWidget {
  const ToolkitScreen({super.key});

  static const _categories = [
    'Strategy',
    'Marketing',
    'Sales',
    'Finance',
    'Innovation',
    'Operations',
    'Leadership',
    'Startup',
    'Customer',
  ];

  static const _icons = [
    Icons.account_tree_outlined,
    Icons.campaign_outlined,
    Icons.handshake_outlined,
    Icons.account_balance_wallet_outlined,
    Icons.lightbulb_outline,
    Icons.settings_suggest_outlined,
    Icons.groups_outlined,
    Icons.rocket_launch_outlined,
    Icons.favorite_border,
  ];

  @override
  Widget build(BuildContext context) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DEBUG MARKER
            const Text(
              '🔥 TOOLKIT ROOT SCREEN',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Business Toolkit',
              style: Theme.of(context).textTheme.displaySmall,
            ),

            const SizedBox(height: 8),

            Text(
              'Choose the strategic tool you need.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            const SizedBox(height: 24),

            Text(
              'Tools',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            const TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search frameworks',
              ),
            ),

            const SizedBox(height: 28),

            Text(
              'Additional areas',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            _ToolkitToolCard(
              title: 'Lean Canvas',
              description: 'Map your business model and key assumptions.',
              icon: Icons.dashboard_customize_outlined,
              onTap: () => context.push('/toolkit/lean-canvas'),
            ),

            const SizedBox(height: 12),

            _ToolkitToolCard(
              title: 'SWOT Analysis',
              description:
                  'Understand your strengths, weaknesses, opportunities, and threats.',
              icon: Icons.grid_view_rounded,
              onTap: () => context.push('/toolkit/swot-analysis'),
            ),

            const SizedBox(height: 24),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _categories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
              ),
              itemBuilder: (context, index) => SurfaceCard(
                onTap: () => context.go(
                  '/toolkit/category/${_categories[index]}',
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      _icons[index],
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Text(
                      _categories[index],
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}

class _ToolkitToolCard extends StatelessWidget {
  const _ToolkitToolCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String description;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SurfaceCard(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: .12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_outward_rounded),
          ],
        ),
      );
}
