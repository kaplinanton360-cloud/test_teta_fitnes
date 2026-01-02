# TetaFitness Project Documentation

## Overview
TetaFitness is a mobile fitness application built with Flutter, designed for Russian-speaking users. It provides workout plans, meal plans, and calorie tracking.

## Tech Stack
- **Framework:** Flutter
- **State Management:** Provider
- **Navigation:** GoRouter
- **Local Storage:** Hive
- **Charts:** FL Chart
- **Localization:** flutter_localizations (Russian)
- **Design:** Material 3, Google Fonts (Roboto)

## Features
1.  **Monthly Workout Plan:**
    *   30-day plan with varied exercises.
    *   Progress tracking (completion checkboxes).
    *   Logic in `WorkoutProvider`.

2.  **Daily Meal Plan:**
    *   Dynamic meal suggestions (Breakfast, Lunch, Dinner, Snack).
    *   Calorie information.
    *   Logic in `NutritionProvider`.

3.  **Calorie Counter:**
    *   Track daily calorie intake.
    *   Add custom food items.
    *   Visual progress chart (Pie Chart).
    *   Logic in `NutritionProvider`.

## Architecture
The project follows a **Feature-First** architecture:
- `lib/src/features/`: Contains feature-specific code (screens, models, providers, widgets).
- `lib/src/core/`: Contains shared utilities, theme, and constants.
- `lib/src/common_widgets/`: Contains reusable UI components.

## Setup
1.  Run `flutter pub get` to install dependencies.
2.  Run `flutter run` to start the app.
3.  Localization files are in `lib/l10n/`. Run `flutter gen-l10n` to regenerate if needed.
