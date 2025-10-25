import 'package:flutter/foundation.dart';

class StepCounterProvider with ChangeNotifier {
  int _steps = 0;

  int get steps => _steps;

  void setSteps(int newSteps) {
    _steps = newSteps;
    notifyListeners();
  }
}
