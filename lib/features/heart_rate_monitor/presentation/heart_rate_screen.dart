import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/features/heart_rate_monitor/domain/providers/heart_rate_provider.dart';

class HeartRateScreen extends StatelessWidget {
  const HeartRateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HeartRateProvider(),
      child: Consumer<HeartRateProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Icon(
                    Icons.favorite,
                    size: 100,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Your Heart Rate',
                    style: TextStyle(fontSize: 30),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${provider.heartRate} BPM',
                    style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Last updated: ${provider.lastUpdated}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      provider.fetchData();
                    },
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
