import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/surface_card.dart';

class WorkspaceScreen extends StatelessWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Workspace',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add),
                  label: const Text('New'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Your projects and active frameworks.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 28),
            const SectionHeader(title: 'Projects'),
            const SizedBox(height: 10),
            ...const [
              _ProjectTile('Northstar', '4 frameworks'),
              _ProjectTile('Orbital Studio', '2 frameworks'),
              _ProjectTile('Personal Ventures', '6 frameworks'),
            ],
            const SizedBox(height: 24),
            const SectionHeader(title: 'Recent frameworks'),
            const SizedBox(height: 10),
            ...const [
              _FrameworkTile('Business Model Canvas', 'Northstar'),
              _FrameworkTile('Value Proposition Canvas', 'Orbital Studio'),
            ],
          ],
        ),
      );
}

class _ProjectTile extends StatelessWidget {
  const _ProjectTile(this.title, this.subtitle);
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SurfaceCard(
          onTap: () {},
          child: Row(
            children: [
              const Icon(Icons.folder_outlined),
              const SizedBox(width: 12),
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

class _FrameworkTile extends StatelessWidget {
  const _FrameworkTile(this.title, this.project);
  final String title;
  final String project;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SurfaceCard(
          onTap: () {},
          child: Row(
            children: [
              Icon(
                Icons.auto_awesome_outlined,
                color: Theme.of(context).colorScheme.secondary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    Text(project,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              const Text('Draft'),
            ],
          ),
        ),
      );
}
