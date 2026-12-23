# Student Tools — Unit Converter & GPA Calculator

App 2 of the TAU CSC 307 holiday practical. This Flutter app provides a live
unit converter and a quick course-based GPA calculator.

## Features

- Convert temperature (°C, °F, K), length (m, ft, cm), and weight (kg, lb, g).
- Swap conversion units and see results update as you type.
- Add and remove courses with credit units and letter grades.
- Calculate a weighted GPA on a 5-point scale (A = 5 through F = 0).
- Validate course names and positive numeric credit units.

## Project structure

- `lib/app.dart` and `lib/main.dart` set up and launch the app.
- `lib/screens/` contains the home tabs, unit converter, and GPA calculator.
- `lib/models/` defines the course and unit-category models.
- `lib/theme/`, `lib/widgets/`, and `lib/utils/` hold shared styling,
  presentation components, and number formatting.

## Run

From this directory:

```powershell
flutter run -d chrome
```

Run the widget tests and static analysis with:

```powershell
flutter test
flutter analyze
```
