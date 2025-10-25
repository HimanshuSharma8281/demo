import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:health_tracker/features/calorie_tracker/data/models/food_item.dart';

class CalorieTrackerProvider with ChangeNotifier {
  List<FoodItem> _foodItems = [];
  int _totalCalories = 0;

  List<FoodItem> get foodItems => _foodItems;
  int get totalCalories => _totalCalories;

  CalorieTrackerProvider() {
    loadFoodItems();
  }

  void addFoodItem(FoodItem foodItem) {
    _foodItems.add(foodItem);
    _totalCalories += foodItem.calories;
    saveFoodItems();
    notifyListeners();
  }

  void removeFoodItem(int index) {
    _totalCalories -= _foodItems[index].calories;
    _foodItems.removeAt(index);
    saveFoodItems();
    notifyListeners();
  }

  void saveFoodItems() async {
    final prefs = await SharedPreferences.getInstance();
    final foodItemsJson = _foodItems.map((item) => item.toJson()).toList();
    await prefs.setString('foodItems', jsonEncode(foodItemsJson));
  }

  void loadFoodItems() async {
    final prefs = await SharedPreferences.getInstance();
    final foodItemsJson = prefs.getString('foodItems');
    if (foodItemsJson != null) {
      final foodItemsList = jsonDecode(foodItemsJson) as List;
      _foodItems = foodItemsList
          .map((item) => FoodItem.fromJson(item))
          .toList();
      _totalCalories = _foodItems.fold(0, (sum, item) => sum + item.calories);
      notifyListeners();
    }
  }
}
