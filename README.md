# Flashcard Quiz

A Flutter-based flashcard quiz application built with Material 3 design. Users can select from multiple categories and test their knowledge with animated flashcards.

## Features

- **Animated Splash Screen** - Branded intro with scale and fade transitions
- **Category Selection** - Java, Operating System, and General Knowledge
- **Flashcard Quiz** - Flashcard Quiz with categorized learning cards
- **Profile Screen** - User progress tracking
- **Material 3 Design** - Deep purple color scheme with gradient cards

## Screens

| Screen | Description |
|--------|-------------|
| Splash | 3-second animated intro |
| Category Selection | Choose a topic to quiz |
| Flashcard Quiz | Answer questions one by one |
| Profile | View learning statistics |

## Getting Started

### Prerequisites

- Flutter SDK ^3.11.3
- Dart SDK

### Installation

```bash
git clone <repository-url>
cd flashcard
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── flashcard.dart                 # Category enum & initial data
├── screens/
│   ├── splash_screen.dart             # Animated launch screen
│   ├── category_screen.dart           # Category selection
│   ├── flashcard_screen.dart          # Quiz interface
│   └── profile_screen.dart            # User profile & stats
```

## Dependencies

- `flutter` ^3.24.0
- `cupertino_icons` ^1.0.8
- `shared_preferences` ^2.2.2
- `flutter_lints` ^6.0.0

## Built With

- Flutter - Cross-platform UI framework
- Material 3 - Design system

## Author

Poorva Chauhan