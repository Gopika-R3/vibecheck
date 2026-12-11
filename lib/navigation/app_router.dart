import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/home/presentation/business_query_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/home/presentation/work_detail_screen.dart';
import '../features/lean_canvas/presentation/lean_canvas_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/splash/presentation/splash_screen.dart';
import '../features/swot/presentation/swot_analysis_screen.dart';
import '../features/toolkit/presentation/toolkit_category_screen.dart';
import '../features/toolkit/presentation/toolkit_screen.dart';
import '../features/workspace/presentation/workspace_screen.dart';
import 'main_scaffold.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (_, state) =>
            fadeSlidePage(child: const SplashScreen(), state: state),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            MainScaffold(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (_, __) => const HomeScreen(),
                routes: [
                  GoRoute(
                    path: 'query',
                    builder: (_, state) => BusinessQueryScreen(
                      initialQuery: state.uri.queryParameters['q'] ?? '',
                    ),
                  ),
                  GoRoute(
                    path: 'work/:workId',
                    builder: (_, state) => WorkDetailScreen(
                      workId: state.pathParameters['workId']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/toolkit',
                builder: (_, __) => const ToolkitScreen(),
                routes: [
                  GoRoute(
                    path: 'lean-canvas',
                    builder: (_, __) => const LeanCanvasScreen(),
                  ),
                  GoRoute(
                    path: 'swot-analysis',
                    builder: (_, __) => const SwotAnalysisScreen(),
                  ),
                  GoRoute(
                    path: 'category/:name',
                    builder: (_, state) => ToolkitCategoryScreen(
                      name: state.pathParameters['name']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/workspace',
                builder: (_, __) => const WorkspaceScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (_, __) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, __) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});

CustomTransitionPage<void> fadeSlidePage({
  required Widget child,
  required GoRouterState state,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offset = Tween<Offset>(
        begin: const Offset(0.02, 0),
        end: Offset.zero,
      ).animate(animation);
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(position: offset, child: child),
      );
    },
  );
}
