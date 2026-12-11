import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/surface_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final stats = [
      ('Projects', '8', Icons.folder_outlined),
      ('Completed', '24', Icons.task_alt_outlined),
      ('Activity', '12', Icons.bolt_outlined),
      ('Business health', '84%', Icons.favorite_outline),
    ];
    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dashboard', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          Text(
            'A clear view of your business momentum.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 26),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final stat = stats[index];
              return SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(stat.$3, color: Theme.of(context).colorScheme.primary),
                    Text(
                      stat.$2,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text(
                      stat.$1,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 26),
          const SectionHeader(title: 'Recent activity'),
          const SizedBox(height: 10),
          ...const [
            _Activity('Updated “Q3 Growth Strategy”', '16 minutes ago'),
            _Activity('Completed SWOT Analysis', 'Yesterday'),
            _Activity('Created Northstar project', 'Jul 25'),
          ],
        ],
      ),
    );
  }
}

class _Activity extends StatelessWidget {
  const _Activity(this.title, this.time);
  final String title;
  final String time;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SurfaceCard(
          child: Row(
            children: [
              const Icon(Icons.circle, size: 8),
              const SizedBox(width: 12),
              Expanded(
                child:
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
              ),
              Text(
                time,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
      );
}
