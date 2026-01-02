// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'ТетаФитнес';

  @override
  String get navHome => 'Главная';

  @override
  String get navWorkout => 'Тренировки';

  @override
  String get navNutrition => 'Питание';

  @override
  String get navCalories => 'Калории';

  @override
  String get navProfile => 'Профиль';

  @override
  String get workoutTitle => 'План тренировок';

  @override
  String get nutritionTitle => 'План питания';

  @override
  String get caloriesTitle => 'Счетчик калорий';

  @override
  String get caloriesLeft => 'Осталось';

  @override
  String get caloriesConsumed => 'Съедено';

  @override
  String get caloriesBurned => 'Сожжено';

  @override
  String get todayWorkout => 'Тренировка сегодня';

  @override
  String get startWorkout => 'Начать';

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get mealSnack => 'Перекус';

  @override
  String get addFood => 'Добавить еду';
}
