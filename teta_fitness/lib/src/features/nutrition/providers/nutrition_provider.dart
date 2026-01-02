import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/food_item.dart';

class NutritionProvider extends ChangeNotifier {
  final List<FoodItem> _consumedFood = [];
  int _targetCalories = 2000;
  
  List<FoodItem> get consumedFood => _consumedFood;
  int get targetCalories => _targetCalories;
  
  int get totalConsumed => _consumedFood.fold(0, (sum, item) => sum + item.calories);
  int get remaining => _targetCalories - totalConsumed;

  final _uuid = const Uuid();

  void addFood(String name, int calories) {
    final food = FoodItem(
      id: _uuid.v4(),
      name: name,
      calories: calories,
      protein: 0,
      carbs: 0,
      fats: 0,
    );
    _consumedFood.add(food);
    notifyListeners();
  }

  void removeFood(String id) {
    _consumedFood.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void setTarget(int target) {
    _targetCalories = target;
    notifyListeners();
  }
  
  List<Map<String, String>> getDailyMealPlan() {
    return [
      {'title': 'Завтрак', 'desc': 'Овсяная каша с ягодами (350 ккал)'},
      {'title': 'Обед', 'desc': 'Куриная грудка с гречкой (500 ккал)'},
      {'title': 'Полдник', 'desc': 'Творог с орехами (200 ккал)'},
      {'title': 'Ужин', 'desc': 'Овощной салат с рыбой (300 ккал)'},
    ];
  }
}
