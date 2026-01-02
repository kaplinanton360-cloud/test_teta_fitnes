import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Dashboard', style: ShadTheme.of(context).textTheme.h1),
            const SizedBox(height: 20),
            ShadButton(
              child: const Text('Go to Workouts'),
              onPressed: () => context.go('/workouts'),
            ),
             const SizedBox(height: 20),
            ShadButton(
              child: const Text('Profile'),
              onPressed: () => context.go('/profile'),
            ),
          ],
        ),
      ),
    );
  }
}
