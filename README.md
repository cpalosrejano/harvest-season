# Harvest

## Description

"Eat seasonal. Support local farmers. Reduce waste."

Harvest is a Flutter application designed to help users discover and consume seasonal produce, supporting local farmers and reducing food waste. The app provides information on available seasonal fruits and vegetables, promoting sustainable eating habits.

## Features

- **Seasonal Produce Information**: Browse fruits and vegetables that are in season.
- **Waste Reduction**: Encourage consumption of seasonal items to minimize waste.
- **Multi-Platform Support**: Available on Android, iOS, Web, Linux, macOS, and Windows.
- **Localization**: Supports multiple languages including English and Spanish.
- **Dark/Light Theme**: Automatic theme switching based on system preferences.
- **Offline Support**: Local data storage using SharedPreferences.
- **Cloud Integration**: Uses Firebase for data management and synchronization.

## Technologies Used

- **Flutter**: Cross-platform UI framework.
- **Firebase**: Backend services including Firestore for data storage and Firebase Core for initialization.
- **GetIt**: Dependency injection.
- **Intl**: Internationalization and localization.
- **SharedPreferences**: Local data persistence.
- **HTTP**: For network requests.

## Supported Platforms

- Android
- iOS
- Web
- Linux
- macOS
- Windows

## Getting Started

### Prerequisites

- Flutter SDK (^3.9.2)
- Dart SDK
- Firebase project setup (for cloud features)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/harvest.git
   cd harvest
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Set up Firebase:
   - Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) to the respective directories.
   - Configure Firebase options in `lib/firebase_options.dart`.

4. Generate launcher icons (optional):
   ```bash
   flutter pub run flutter_launcher_icons
   ```

5. Run the app:
   ```bash
   flutter run
   ```

### Building for Production

- **Android**: `flutter build apk` or `flutter build appbundle`
- **iOS**: `flutter build ios`
- **Web**: `flutter build web`
- **Desktop**: `flutter build linux`, `flutter build macos`, `flutter build windows`

## Project Structure

- `lib/`: Main application code
  - `data/`: Data layer with datasources and repositories
  - `di/`: Dependency injection setup
  - `domain/`: Business logic and models
  - `ui/`: User interface components
  - `utils/`: Utility functions
  - `l10n/`: Localization files
- `assets/`: Images and icons
- `android/`, `ios/`, `web/`, `linux/`, `macos/`, `windows/`: Platform-specific code

## Version

Current version: 0.1.0
