import 'package:flutter/material.dart';

class LeanCanvasEmptyState extends StatelessWidget {
  const LeanCanvasEmptyState({required this.onCreate, super.key});
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(28)),
                child: Icon(Icons.dashboard_customize_outlined,
                    size: 38, color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 22),
              Text('No Lean Canvas yet.',
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                  'Create a canvas to capture and refine your strategic assumptions.',
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center),
              const SizedBox(height: 24),
              FilledButton.icon(
                  onPressed: onCreate,
                  icon: const Icon(Icons.add),
                  label: const Text('Create Lean Canvas')),
            ],
          ),
        ),
      );
}
