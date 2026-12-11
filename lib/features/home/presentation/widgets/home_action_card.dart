import 'package:flutter/material.dart';

import '../../../../widgets/surface_card.dart';

class HomeActionCard extends StatelessWidget {
  const HomeActionCard(
      {required this.icon,
      required this.label,
      required this.onTap,
      super.key});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => SurfaceCard(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(12)),
                child:
                    Icon(icon, color: Theme.of(context).colorScheme.primary)),
            Row(children: [
              Expanded(
                  child: Text(label,
                      style: Theme.of(context).textTheme.titleMedium)),
              const Icon(Icons.arrow_outward_rounded, size: 18)
            ]),
          ],
        ),
      );
}
