import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/features/settings/domain/providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<SettingsProvider>(
          builder: (context, provider, child) {
            return Column(
              children: [
                _buildSettingsTile(
                  context,
                  title: 'Step Goal',
                  value: provider.stepGoal.toString(),
                  onTap: () => _showGoalDialog(context, 'Step Goal', provider.stepGoal, provider.setStepGoal),
                ),
                _buildSettingsTile(
                  context,
                  title: 'Calorie Goal',
                  value: provider.calorieGoal.toString(),
                  onTap: () => _showGoalDialog(context, 'Calorie Goal', provider.calorieGoal, provider.setCalorieGoal),
                ),
                _buildSettingsTile(
                  context,
                  title: 'Water Goal (glasses)',
                  value: provider.waterGoal.toString(),
                  onTap: () => _showGoalDialog(context, 'Water Goal', provider.waterGoal, provider.setWaterGoal),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  ListTile _buildSettingsTile(BuildContext context, {required String title, required String value, required VoidCallback onTap}) {
    return ListTile(
      title: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.edit),
      onTap: onTap,
    );
  }

  void _showGoalDialog(BuildContext context, String title, int currentValue, Function(int) onSave) {
    final controller = TextEditingController(text: currentValue.toString());
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Set $title'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: title,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final newValue = int.tryParse(controller.text);
                if (newValue != null) {
                  onSave(newValue);
                }
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
