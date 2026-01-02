import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Signup', style: ShadTheme.of(context).textTheme.h1),
      ),
    );
  }
}
