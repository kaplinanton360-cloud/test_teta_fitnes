import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workouts')),
      body: Center(
        child: Text('Workouts', style: ShadTheme.of(context).textTheme.h1),
      ),
    );
  }
}
