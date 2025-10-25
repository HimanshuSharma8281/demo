import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/features/calorie_tracker/domain/providers/calorie_tracker_provider.dart';
import 'package:health_tracker/features/heart_rate_monitor/domain/providers/heart_rate_provider.dart';
import 'package:health_tracker/features/step_counter/domain/providers/step_counter_provider.dart';
import 'package:health_tracker/features/water_tracker/domain/providers/water_tracker_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildDashboardCard(
              context,
              icon: Icons.directions_walk,
              title: 'Steps',
              value: Provider.of<StepCounterProvider>(context).steps.toString(),
              color: Colors.green,
            ),
            _buildDashboardCard(
              context,
              icon: Icons.fastfood,
              title: 'Calories',
              value: Provider.of<CalorieTrackerProvider>(context).totalCalories.toString(),
              color: Colors.orange,
            ),
            _buildDashboardCard(
              context,
              icon: Icons.local_drink,
              title: 'Water',
              value: '${Provider.of<WaterTrackerProvider>(context).waterIntake} / ${Provider.of<WaterTrackerProvider>(context).dailyGoal}',
              color: Colors.blue,
            ),
            _buildDashboardCard(
              context,
              icon: Icons.favorite,
              title: 'Heart Rate',
              value: '${Provider.of<HeartRateProvider>(context).heartRate} BPM',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, {required IconData icon, required String title, required String value, required Color color}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
