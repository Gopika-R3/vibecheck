import 'package:flutter/material.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/surface_card.dart';

/// Local business-thinking workspace, ready to receive a future AI response.
class BusinessQueryScreen extends StatelessWidget {
  const BusinessQueryScreen({required this.initialQuery, super.key});
  final String initialQuery;

  @override
  Widget build(BuildContext context) => AppPage(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Business brief',
              style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          Text('Use this prompt to start a focused business exploration.',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 24),
          SurfaceCard(
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.auto_awesome_outlined,
                color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
                child: Text(initialQuery,
                    style: Theme.of(context).textTheme.titleMedium))
          ])),
          const SizedBox(height: 24),
          Text('Suggested next steps',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          const _NextStep(
              number: '01',
              title: 'Clarify the customer and the desired outcome'),
          const _NextStep(
              number: '02',
              title: 'Choose a framework from the Business Toolkit'),
          const _NextStep(
              number: '03', title: 'Turn the recommendation into a workspace'),
        ]),
      );
}

class _NextStep extends StatelessWidget {
  const _NextStep({required this.number, required this.title});
  final String number;
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SurfaceCard(
          child: Row(children: [
        Text(number,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Theme.of(context).colorScheme.primary)),
        const SizedBox(width: 14),
        Expanded(
            child: Text(title, style: Theme.of(context).textTheme.titleMedium))
      ])));
}
