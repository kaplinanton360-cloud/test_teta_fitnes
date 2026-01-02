import 'package:hive/hive.dart';

part 'exercise.g.dart';

@HiveType(typeId: 0)
class Exercise {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final int sets;
  
  @HiveField(4)
  final String reps;
  
  @HiveField(5)
  final bool isCompleted;

  Exercise({
    required this.id,
    required this.name,
    required this.description,
    required this.sets,
    required this.reps,
    this.isCompleted = false,
  });

  Exercise copyWith({bool? isCompleted}) {
    return Exercise(
      id: id,
      name: name,
      description: description,
      sets: sets,
      reps: reps,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

@HiveType(typeId: 1)
class WorkoutDay {
  @HiveField(0)
  final int dayNumber;
  
  @HiveField(1)
  final List<Exercise> exercises;
  
  @HiveField(2)
  final bool isCompleted;

  WorkoutDay({
    required this.dayNumber,
    required this.exercises,
    this.isCompleted = false,
  });
}
