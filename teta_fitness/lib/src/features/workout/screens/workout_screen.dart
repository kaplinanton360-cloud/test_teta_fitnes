import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/workout_provider.dart';
import '../../../../l10n/gen/app_localizations.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final workoutProvider = context.watch<WorkoutProvider>();
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.workoutTitle)),
      body: ListView.builder(
        itemCount: workoutProvider.workoutPlan.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final day = workoutProvider.workoutPlan[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ExpansionTile(
              leading: CircleAvatar(child: Text('${day.dayNumber}')),
              title: Text('День ${day.dayNumber}'),
              children: day.exercises.map((ex) => ListTile(
                title: Text(ex.name),
                subtitle: Text('${ex.sets}x${ex.reps}'),
                trailing: Checkbox(
                  value: ex.isCompleted,
                  onChanged: (val) {
                    workoutProvider.toggleExerciseCompletion(index, ex.id);
                  },
                ),
              )).toList(),
            ),
          );
        },
      ),
    );
  }
}
