import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WaterTrackerProvider with ChangeNotifier {
  int _waterIntake = 0;
  final int _dailyGoal = 8;

  int get waterIntake => _waterIntake;
  int get dailyGoal => _dailyGoal;

  WaterTrackerProvider() {
    loadWaterIntake();
  }

  void addWater() {
    _waterIntake++;
    saveWaterIntake();
    notifyListeners();
  }

  void removeWater() {
    if (_waterIntake > 0) {
      _waterIntake--;
      saveWaterIntake();
      notifyListeners();
    }
  }

  void saveWaterIntake() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('waterIntake', _waterIntake);
  }

  void loadWaterIntake() async {
    final prefs = await SharedPreferences.getInstance();
    _waterIntake = prefs.getInt('waterIntake') ?? 0;
    notifyListeners();
  }
}
