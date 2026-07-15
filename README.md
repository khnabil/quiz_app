# Student Grade Tracker

A Flutter application built to track student subjects, marks, and grades. This project demonstrates strict state management utilizing the `provider` package with absolutely zero usage of `setState`.

## Features
* **Add Subjects:** A validated form to input subject names and marks (0-100).
* **Subject List:** View all entered subjects with their computed letter grades. Includes swipe-to-delete functionality.
* **Live Summary:** A dashboard displaying total subjects, average mark, overall grade, and total passed subjects, updating instantly via Provider.
* **Custom Theming:** A dynamic light and dark mode toggle built directly into the AppBar, utilizing strictly custom `ThemeData` with no default or hardcoded colors in the UI files.

## Technical Details
* **State Management:** `provider` (ChangeNotifier)
* **Data Processing:** Utilizes `.map()`, `.fold()`, and `.where()` for summary calculations.
* **Architecture:** 100% StatelessWidgets.

## How to Run
1. Ensure you have the Flutter SDK installed and an emulator/device running.
2. Clone this repository.
3. Navigate to the project root directory in your terminal.
4. Run `flutter pub get` to install dependencies (specifically `provider`).
5. Run `flutter run` to launch the app.
