import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/exercise.dart';

class WorkoutProvider extends ChangeNotifier {
  List<WorkoutDay> _workoutPlan = [];
  
  List<WorkoutDay> get workoutPlan => _workoutPlan;

  final _uuid = const Uuid();

  WorkoutProvider() {
    _generateMonthlyPlan();
  }

  void _generateMonthlyPlan() {
    // Generate 30 days of workouts
    // varied exercises
    final exercisesPool = [
      {'name': 'Приседания', 'desc': 'Классические приседания', 'sets': 3, 'reps': '15'},
      {'name': 'Отжимания', 'desc': 'Отжимания от пола', 'sets': 3, 'reps': '12'},
      {'name': 'Планка', 'desc': 'Удержание планки', 'sets': 3, 'reps': '45 сек'},
      {'name': 'Выпады', 'desc': 'Выпады на каждую ногу', 'sets': 3, 'reps': '12'},
      {'name': 'Берпи', 'desc': 'Прыжки с отжиманием', 'sets': 3, 'reps': '10'},
      {'name': 'Скручивания', 'desc': 'Пресс', 'sets': 3, 'reps': '20'},
    ];

    _workoutPlan = List.generate(30, (index) {
      // Shuffle exercises to make it varied
      final dailyExercises = [...exercisesPool]..shuffle();
      final selected = dailyExercises.take(4).map((e) => Exercise(
        id: _uuid.v4(),
        name: e['name'] as String,
        description: e['desc'] as String,
        sets: e['sets'] as int,
        reps: e['reps'] as String,
      )).toList();

      return WorkoutDay(dayNumber: index + 1, exercises: selected);
    });
    notifyListeners();
  }

  void toggleExerciseCompletion(int dayIndex, String exerciseId) {
    final day = _workoutPlan[dayIndex];
    final exIndex = day.exercises.indexWhere((e) => e.id == exerciseId);
    if (exIndex != -1) {
      final ex = day.exercises[exIndex];
      day.exercises[exIndex] = ex.copyWith(isCompleted: !ex.isCompleted);
      notifyListeners();
    }
  }
}
