import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/nutrition_provider.dart';
import '../../../../l10n/gen/app_localizations.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NutritionProvider>();
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(title: Text(l10n.nutritionTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildChart(context, provider),
            const SizedBox(height: 24),
            Text('План питания на сегодня', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...provider.getDailyMealPlan().map((meal) => Card(
              child: ListTile(
                leading: const Icon(Icons.restaurant),
                title: Text(meal['title']!),
                subtitle: Text(meal['desc']!),
              ),
            )),
            const SizedBox(height: 24),
            Text('Дневник', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...provider.consumedFood.map((food) => ListTile(
              title: Text(food.name),
              trailing: Text('${food.calories} ккал'),
              onLongPress: () => provider.removeFood(food.id),
            )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddFoodDialog(context, provider),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildChart(BuildContext context, NutritionProvider provider) {
    return SizedBox(
      height: 200,
      child: PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              value: provider.totalConsumed.toDouble(),
              color: Colors.teal,
              radius: 50,
              title: '${provider.totalConsumed}',
            ),
            PieChartSectionData(
              value: (provider.remaining > 0 ? provider.remaining : 0).toDouble(),
              color: Colors.grey[300],
              radius: 40,
              title: '',
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFoodDialog(BuildContext context, NutritionProvider provider) {
    final nameCtrl = TextEditingController();
    final calCtrl = TextEditingController();
    
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Добавить еду'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Название')),
            TextField(controller: calCtrl, decoration: const InputDecoration(labelText: 'Калории'), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Отмена')),
          ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.isNotEmpty && calCtrl.text.isNotEmpty) {
                provider.addFood(nameCtrl.text, int.tryParse(calCtrl.text) ?? 0);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }
}
