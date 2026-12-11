import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/app_page.dart';
import '../../../widgets/section_header.dart';
import 'widgets/home_action_card.dart';
import 'widgets/recent_work_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  bool _isSearchActive = false;

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _openBusinessQuery() {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      _searchFocusNode.requestFocus();
      return;
    }
    context.push('/home/query?q=${Uri.encodeComponent(query)}');
  }

  @override
  Widget build(BuildContext context) {
    final actions = [
      ('AI Consultant', Icons.auto_awesome_outlined, '/workspace'),
      ('Business Toolkit', Icons.grid_view_outlined, '/toolkit/lean-canvas'),
      ('Workspace', Icons.folder_outlined, '/workspace'),
      ('Dashboard', Icons.insights_outlined, '/dashboard'),
    ];

    return AppPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Good Evening.',
              style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 6),
          Text('What business problem are you solving today?',
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 28),
          TextField(
            controller: _searchController,
            focusNode: _searchFocusNode,
            textInputAction: TextInputAction.go,
            onSubmitted: (_) => _openBusinessQuery(),
            onTap: () => setState(() => _isSearchActive = true),
            onTapOutside: (_) => setState(() => _isSearchActive = false),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.auto_awesome_outlined),
              hintText: 'Ask about strategy, growth, or operations…',
              suffixIcon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: _isSearchActive
                    ? IconButton(
                        key: const ValueKey('submit-query'),
                        tooltip: 'Explore question',
                        onPressed: _openBusinessQuery,
                        icon: const Icon(Icons.arrow_upward_rounded))
                    : const SizedBox(key: ValueKey('empty-suffix')),
              ),
            ),
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Quick actions'),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: actions.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.45),
            itemBuilder: (context, index) {
              final action = actions[index];
              return HomeActionCard(
                  icon: action.$2,
                  label: action.$1,
                  onTap: () => context.go(action.$3));
            },
          ),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Recent work', actionLabel: 'View all'),
          const SizedBox(height: 12),
          RecentWorkCard(
              title: 'Q3 Growth Strategy',
              type: 'Strategy canvas',
              progress: 'In progress',
              progressValue: .68,
              onTap: () => context.push('/home/work/q3-growth-strategy')),
          RecentWorkCard(
              title: 'Ideal Customer Profile',
              type: 'Customer framework',
              progress: 'Updated today',
              progressValue: .92,
              onTap: () => context.push('/home/work/ideal-customer-profile')),
          RecentWorkCard(
              title: 'Launch Readiness',
              type: 'Go-to-market plan',
              progress: 'Draft',
              progressValue: .3,
              onTap: () => context.push('/home/work/launch-readiness')),
        ],
      ),
    );
  }
}
