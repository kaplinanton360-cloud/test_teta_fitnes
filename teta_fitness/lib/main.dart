import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'src/app.dart';
import 'src/features/workout/models/exercise.dart';
import 'src/features/nutrition/models/food_item.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Hive.initFlutter();
  
  Hive.registerAdapter(ExerciseAdapter());
  Hive.registerAdapter(WorkoutDayAdapter());
  Hive.registerAdapter(FoodItemAdapter());
  
  // Open boxes if needed for persistence
  // await Hive.openBox<WorkoutDay>('workoutBox');
  
  runApp(TetaFitnessApp());
}