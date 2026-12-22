# BeFit: Fitness Tracker

A workout app that shows how to do each exercise and keeps a running total of your activity. Built with Flutter during my internship at CodeAlpha.

<p>
  <img src="docs/screenshots/home.webp" width="240" alt="Home screen with workout plans and body areas">
  <img src="docs/screenshots/plan.webp" width="240" alt="Daily exercise plan with its exercises">
  <img src="docs/screenshots/report.webp" width="240" alt="Activity report with totals and a weekly chart">
  <img src="docs/screenshots/setup.webp" width="240" alt="First setup question">
</p>

*Shown with sample data.*

## Features

- **Exercises by body part:** chest, shoulders, arms, back, stomach and legs
- **Two ready-made plans:** a daily exercise plan and a full-body HIIT plan
- **Exercise guides:** an animation and a short instruction for each exercise
- **Activity report:** total workouts, minutes and calories, saved to your account
- **Sign-in:** email or Google
- **Setup screens:** gender, age, height, weight and goal
- **Dark design:** graphite and volt on every screen, with layouts tested at three phone sizes and with larger text

> **Work in progress:** the statistics chart on the report screen shows sample data, the setup answers do not change the plans yet, and the "Forgot password?" button is not connected yet.

## Built with

| Area | Tools |
| :-- | :-- |
| App | Flutter, Dart |
| State management | Bloc / Cubit |
| Backend | Firebase Authentication, Cloud Firestore |
| Exercise data | [ExerciseDB API](https://rapidapi.com/justin-WFnsXH_t6/api/exercisedb) through Dio |
| Charts | fl_chart |

## Project structure

```
lib/
├── core/            # Constants, API client, cache and shared widgets
└── features/
    ├── auth/
    ├── home/
    ├── report/
    ├── settings/
    ├── setup/
    ├── splash/
    └── workout_plans/
```

## Run it locally

You need a Flutter version that includes Dart 3.5.3 or later, your own Firebase project, and an ExerciseDB key from RapidAPI.

1. Clone the project and install the packages:

   ```bash
   git clone https://github.com/alaamorsi/CodeAlpha_Fitness_Tracker_App.git
   cd CodeAlpha_Fitness_Tracker_App
   flutter pub get
   ```

2. Run `flutterfire configure` to connect your Firebase project. Turn on Authentication (Email/Password and Google) and Cloud Firestore.
3. Create `api_keys.json` in the project folder with your key. Git ignores this file.

   ```json
   { "EXERCISE_API_KEY": "your-key" }
   ```

4. Run the app with `flutter run --dart-define-from-file=api_keys.json`.

## Tests

Run `flutter test`. The widget and layout tests need no Firebase project or API key.

## Author

**Alaa Morsy Fathy**, Flutter Developer · [GitHub](https://github.com/alaamorsi) · [LinkedIn](https://www.linkedin.com/in/alaa-morsy-fathy)
