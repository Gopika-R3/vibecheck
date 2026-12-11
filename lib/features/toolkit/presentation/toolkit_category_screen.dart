import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/app_page.dart';

class ToolkitCategoryScreen extends StatelessWidget {
  const ToolkitCategoryScreen({required this.name, super.key});
  final String name;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back),
          ),
        ),
        body: AppPage(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 10),
              Text(
                'Curated $name frameworks will live here.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 100),
              Center(
                child: Icon(
                  Icons.inventory_2_outlined,
                  size: 48,
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      );
}
