import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  int _stepGoal = 10000;
  int _calorieGoal = 2000;
  int _waterGoal = 8;

  int get stepGoal => _stepGoal;
  int get calorieGoal => _calorieGoal;
  int get waterGoal => _waterGoal;

  SettingsProvider() {
    loadGoals();
  }

  Future<void> loadGoals() async {
    final prefs = await SharedPreferences.getInstance();
    _stepGoal = prefs.getInt('stepGoal') ?? 10000;
    _calorieGoal = prefs.getInt('calorieGoal') ?? 2000;
    _waterGoal = prefs.getInt('waterGoal') ?? 8;
    notifyListeners();
  }

  Future<void> setStepGoal(int goal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('stepGoal', goal);
    _stepGoal = goal;
    notifyListeners();
  }

  Future<void> setCalorieGoal(int goal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('calorieGoal', goal);
    _calorieGoal = goal;
    notifyListeners();
  }

  Future<void> setWaterGoal(int goal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('waterGoal', goal);
    _waterGoal = goal;
    notifyListeners();
  }
}
