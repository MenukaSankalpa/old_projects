import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/health_provider.dart';
import '../models/health_record.dart';
import 'record_list_screen.dart';
import 'add_record_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  Map<String, int> calculateTodayTotals(List<HealthRecord> records) {
    final today = DateTime.now();
    int totalSteps = 0, totalCalories = 0, totalWater = 0;

    for (var record in records) {
      final recordDate = DateTime.parse(record.date);
      if (recordDate.year == today.year &&
          recordDate.month == today.month &&
          recordDate.day == today.day) {
        totalSteps += record.steps;
        totalCalories += record.calories;
        totalWater += record.water;
      }
    }

    return {
      'steps': totalSteps,
      'calories': totalCalories,
      'water': totalWater,
    };
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthProvider>(context);
    final totals = calculateTodayTotals(provider.records);

    return Scaffold(
      appBar: AppBar(
        title: const Text('HealthMate Dashboard'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RecordListScreen()),
              );
            },
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddRecordScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: provider.records.isEmpty
          ? const Center(child: Text('No health data available.'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              color: Colors.green[100],
              child: ListTile(
                leading: const Icon(Icons.directions_walk,
                    size: 40, color: Colors.green),
                title: const Text('Steps'),
                subtitle: Text('${totals['steps']} steps today'),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              color: Colors.red[100],
              child: ListTile(
                leading: const Icon(Icons.local_fire_department,
                    size: 40, color: Colors.red),
                title: const Text('Calories Burned'),
                subtitle: Text('${totals['calories']} kcal today'),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              color: Colors.blue[100],
              child: ListTile(
                leading: const Icon(Icons.local_drink,
                    size: 40, color: Colors.blue),
                title: const Text('Water Intake'),
                subtitle: Text('${totals['water']} ml today'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
