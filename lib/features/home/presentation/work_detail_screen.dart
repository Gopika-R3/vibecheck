import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/surface_card.dart';

class WorkDetailScreen extends StatelessWidget {
  const WorkDetailScreen({required this.workId, super.key});
  final String workId;

  String get _title => switch (workId) {
        'q3-growth-strategy' => 'Q3 Growth Strategy',
        'ideal-customer-profile' => 'Ideal Customer Profile',
        'launch-readiness' => 'Launch Readiness',
        _ => 'Workspace item',
      };

  @override
  Widget build(BuildContext context) => AppPage(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_title, style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          Text('A focused workspace for your next business decision.',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 28),
          SurfaceCard(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('Progress',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 14),
                const LinearProgressIndicator(value: .68, minHeight: 6),
                const SizedBox(height: 10),
                Text('Continue shaping this framework in Workspace.',
                    style: Theme.of(context).textTheme.bodyMedium)
              ])),
          const SizedBox(height: 20),
          FilledButton.icon(
              onPressed: () => context.go('/workspace'),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Continue workspace')),
        ]),
      );
}
