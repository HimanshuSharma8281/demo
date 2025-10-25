import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/features/water_tracker/domain/providers/water_tracker_provider.dart';

class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<WaterTrackerProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'Today\'s Water Intake',
                  style: TextStyle(fontSize: 30),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 200,
                  width: 200,
                  child: Stack(
                    children: [
                      SizedBox(
                        height: 200,
                        width: 200,
                        child: CircularProgressIndicator(
                          value: provider.waterIntake / provider.dailyGoal,
                          strokeWidth: 10,
                          backgroundColor: Colors.grey[300],
                        ),
                      ),
                      Center(
                        child: Text(
                          '${provider.waterIntake} / ${provider.dailyGoal}',
                          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    IconButton(
                      onPressed: () {
                        provider.removeWater();
                      },
                      icon: const Icon(Icons.remove),
                      iconSize: 40,
                    ),
                    const SizedBox(width: 20),
                    IconButton(
                      onPressed: () {
                        provider.addWater();
                      },
                      icon: const Icon(Icons.add),
                      iconSize: 40,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
