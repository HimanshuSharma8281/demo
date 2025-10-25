import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_tracker/app/theme/theme.dart';
import 'package:health_tracker/app/providers/theme_provider.dart';
import 'package:health_tracker/features/dashboard/presentation/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Health Tracker',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeProvider.themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}
