import 'package:flutter/material.dart';
import 'package:health/health.dart';

class HeartRateProvider with ChangeNotifier {
  HealthFactory health = HealthFactory();
  int _heartRate = 0;
  String _lastUpdated = 'N/A';

  int get heartRate => _heartRate;
  String get lastUpdated => _lastUpdated;

  Future<void> fetchData() async {
    var types = [
      HealthDataType.HEART_RATE,
    ];

    bool requested = await health.requestAuthorization(types);

    if (requested) {
      var now = DateTime.now();
      List<HealthDataPoint> healthData = await health.getHealthDataFromTypes(
        now.subtract(const Duration(days: 1)),
        now,
        types,
      );

      if (healthData.isNotEmpty) {
        _heartRate = (healthData.first.value as NumericHealthValue).numericValue.toInt();
        _lastUpdated = '${now.hour}:${now.minute}';
        notifyListeners();
      }
    } else {
      // Handle the case where the user denies permission
      print('Permission denied');
    }
  }
}
