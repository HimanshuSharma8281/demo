# Health Tracker App Blueprint

## Overview

A Flutter application to help users track their health and fitness goals. The app will include features for step counting, calorie tracking, water intake, and heart rate monitoring.

## Project Structure

```
lib/
├── app/
│   ├── app.dart
│   ├── providers/
│   │   └── theme_provider.dart
│   └── theme/
│       └── theme.dart
├── features/
│   ├── auth/
│   │   ├── data/
│   │   └── domain/
│   ├── calorie_tracker/
│   ├── dashboard/
│   │   └── presentation/
│   │       └── home_page.dart
│   ├── heart_rate/
│   ├── step_counter/
│   └── water_tracker/
└── main.dart
```

## Features

### Core

*   **Theme Management:** Light and dark mode support with a theme provider.
*   **Navigation:** Bottom navigation bar for switching between features.

### Implemented Features

*   **Dashboard:** The main screen of the app, providing an overview of the user's health data.

### Planned Features

*   **Authentication:** User login and registration.
*   **Step Counter:** Track daily steps using the device's sensors.
*   **Calorie Tracker:** Log food intake and monitor calorie consumption.
*   **Water Tracker:** Record daily water intake.
*   **Heart Rate:** Monitor heart rate using the device's camera or other sensors.
