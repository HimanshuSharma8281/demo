import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/app/app.dart';
import 'package:myapp/app/providers/theme_provider.dart';
import 'package:myapp/features/calorie_tracker/domain/providers/calorie_tracker_provider.dart';
import 'package:myapp/features/heart_rate_monitor/domain/providers/heart_rate_provider.dart';
import 'package:myapp/features/step_counter/domain/providers/step_counter_provider.dart';
import 'package:myapp/features/water_tracker/domain/providers/water_tracker_provider.dart';
import 'package:myapp/features/settings/domain/providers/settings_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => CalorieTrackerProvider()),
        ChangeNotifierProvider(create: (context) => WaterTrackerProvider()),
        ChangeNotifierProvider(create: (context) => HeartRateProvider()),
        ChangeNotifierProvider(create: (context) => StepCounterProvider()),
        ChangeNotifierProvider(create: (context) => SettingsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
