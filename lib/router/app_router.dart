import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/plants/presentation/screens/plants_list_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const PlantsListScreen(),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Route error: ${state.error}'),
    ),
  ),
);