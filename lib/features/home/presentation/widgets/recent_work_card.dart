import 'package:flutter/material.dart';

import '../../../../widgets/surface_card.dart';

class RecentWorkCard extends StatelessWidget {
  const RecentWorkCard(
      {required this.title,
      required this.type,
      required this.progress,
      required this.progressValue,
      required this.onTap,
      super.key});
  final String title;
  final String type;
  final String progress;
  final double progressValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SurfaceCard(
          onTap: onTap,
          child: Column(children: [
            Row(children: [
              Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: .12),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(Icons.description_outlined,
                      color: Theme.of(context).colorScheme.primary)),
              const SizedBox(width: 13),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(type, style: Theme.of(context).textTheme.bodyMedium)
                  ])),
              const Icon(Icons.chevron_right_rounded),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                  child: TweenAnimationBuilder<double>(
                      duration: const Duration(milliseconds: 520),
                      curve: Curves.easeOutCubic,
                      tween: Tween(begin: 0, end: progressValue),
                      builder: (context, value, _) => ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                              value: value, minHeight: 4)))),
              const SizedBox(width: 10),
              Text(progress,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontSize: 12)),
            ]),
          ]),
        ),
      );
}
