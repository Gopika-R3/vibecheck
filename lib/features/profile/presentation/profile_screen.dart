import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/surface_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => AppPage(
        child: Column(
          children: [
            const SizedBox(height: 12),
            CircleAvatar(
              radius: 42,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: .2),
              child: Icon(
                Icons.person,
                size: 42,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 14),
            Text('Alex Morgan',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 3),
            Text(
              'Founder · VibeCheck',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 32),
            const _ProfileRow(
              icon: Icons.workspace_premium_outlined,
              title: 'Subscription',
              subtitle: 'Free plan',
            ),
            const _ProfileRow(
              icon: Icons.settings_outlined,
              title: 'Settings',
              subtitle: 'Preferences and account',
            ),
            const _ProfileRow(
              icon: Icons.dark_mode_outlined,
              title: 'Appearance',
              subtitle: 'Dark mode',
            ),
            const _ProfileRow(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: 'VibeCheck v0.1.0',
            ),
          ],
        ),
      );
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SurfaceCard(
          onTap: () {},
          child: Row(
            children: [
              Icon(icon),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    Text(subtitle,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      );
}
