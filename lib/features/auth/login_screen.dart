import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Login', style: ShadTheme.of(context).textTheme.h1),
            const SizedBox(height: 20),
            ShadButton(
              child: const Text('Go to Onboarding'),
              onPressed: () => context.go('/onboarding'),
            ),
          ],
        ),
      ),
    );
  }
}
