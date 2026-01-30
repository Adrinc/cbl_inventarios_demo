import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:inventarios_demo/pages/pages.dart';
import 'package:inventarios_demo/services/navigation_service.dart';

/// The route configuration for CBLuna Inventarios Demo
final GoRouter router = GoRouter(
  debugLogDiagnostics: true,
  navigatorKey: NavigationService.navigatorKey,
  initialLocation: '/',
  errorBuilder: (context, state) => const MainLayout(
    child: PageNotFoundPage(),
  ),
  routes: <RouteBase>[
    // Dashboard (Home)
    GoRoute(
      path: '/',
      name: 'dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const MainLayout(
          child: DashboardPage(),
        );
      },
    ),

    // Inventory
    GoRoute(
      path: '/inventory',
      name: 'inventory',
      builder: (BuildContext context, GoRouterState state) {
        return const MainLayout(
          child: InventoryPage(),
        );
      },
    ),

    // Movements
    GoRoute(
      path: '/movements',
      name: 'movements',
      builder: (BuildContext context, GoRouterState state) {
        return const MainLayout(
          child: MovementsPage(),
        );
      },
    ),

    // Reports
    GoRoute(
      path: '/reports',
      name: 'reports',
      builder: (BuildContext context, GoRouterState state) {
        return const MainLayout(
          child: ReportsPage(),
        );
      },
    ),

    // Alerts
    GoRoute(
      path: '/alerts',
      name: 'alerts',
      builder: (BuildContext context, GoRouterState state) {
        return const MainLayout(
          child: AlertsPage(),
        );
      },
    ),
  ],
);
