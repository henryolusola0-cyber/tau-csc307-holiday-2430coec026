# TAU CSC 307 Holiday Practical

**Student:** John Emmanuel Henry  
**Matric number:** 24/30COEC026  
**Flutter version:** 3.50.4  
**Programme:** Software Engineering

This repository contains two Flutter apps for the holiday practical, as permitted
for Software Engineering students.

## Apps

### App 1 — Student Digital ID

A responsive student profile card with academic and contact information and a
light/dark mode switch.

**Run the app:**

```powershell
cd app1_profile_card
flutter pub get
flutter run -d chrome
```

**Screenshots**

| Light mode | Dark mode |
| --- | --- |
| ![Student profile in light mode](./app1_profile_card/screenshots/profile-light.png) | ![Student profile in dark mode](./app1_profile_card/screenshots/profile-dark.png) |

### App 2 — Unit Converter & GPA Calculator

A two-tab student utility app. The converter supports temperature, length, and
weight. The GPA calculator lets students add and remove courses and calculates
a credit-weighted GPA on a 5-point scale.

**Run the app:**

```powershell
cd app2_unit_converter
flutter pub get
flutter run -d chrome
```

**Screenshots**

| Unit converter | GPA calculator |
| --- | --- |
| ![Unit converter with a live result](./app2_unit_converter/screenshots/unit-converter.png) | ![GPA calculator with a course and calculated GPA](./app2_unit_converter/screenshots/gpa-calculator.png) |

## Tests

Run the widget tests for either app from that app's directory:

```powershell
flutter test
```

