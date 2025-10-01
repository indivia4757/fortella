# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Fortella is a Flutter mobile application that provides AI-powered fortune telling through palm reading and couple compatibility analysis. The app captures photos via camera or gallery selection and uses OpenAI's GPT-4 Vision API to generate detailed fortune readings in both Korean and English.

## Development Commands

**Prerequisites:** Flutter SDK installed and available in PATH at `/Users/gme/development/flutter/bin/flutter`

### Core Development Commands
- `flutter run` - Run app in debug mode with hot reload
- `flutter run --release` - Run optimized release build
- `flutter build apk --release` - Build Android APK for distribution
- `flutter build appbundle --release` - Build Android App Bundle for Play Store
- `flutter build ios --release --no-codesign` - Build iOS app (requires macOS/Xcode)

### Code Quality & Testing
- `flutter analyze` - Run Dart static analysis using `flutter_lints`
- `flutter test` - Execute all widget and unit tests
- `flutter pub get` - Install/refresh dependencies from pubspec.yaml

### iOS-specific Commands
- `cd ios && pod install` - Install iOS dependencies (required after adding new packages)
- `open ios/Runner.xcworkspace` - Open iOS project in Xcode

### Development Tools
- `flutter doctor` - Verify Flutter installation and dependencies
- `flutter devices` - List available test devices
- `flutter clean` - Clean build artifacts and reset the project
- `flutter gen-l10n` - Generate localization files from ARB sources

## Architecture

### State Management & Localization
- **Provider Pattern**: Uses `provider` package for state management
- **LanguageService**: Manages i18n between Korean/English with SharedPreferences persistence
- **Localization**: Full i18n support via `flutter_localizations` with ARB files in `lib/l10n/`

### Service Layer Architecture
- **ChatGPTService**: OpenAI GPT-4 Vision API integration with specialized prompts for palm and compatibility analysis
- **ImageService**: Camera and gallery image handling with base64 conversion
- **AdService**: Google AdMob integration with banner and interstitial ads
- **UserProfileService**: User profile management with local storage
- **ReportService**: Supabase integration for user reports and feedback

### Screen Architecture
- **HomeScreen**: Landing page with fortune type selection (palm, compatibility) and language switcher
- **FortuneScreen**: Multi-image capture interface supporting left hand, right hand, or both hands for palm reading
- **CoupleCompatibilityScreen**: Dual image capture for couple compatibility analysis
- **ProfileScreen**: User profile management with gender and birth date settings

### Key Technical Features
- **Multi-image Analysis**: Supports single/dual image (one hand/both hands/couple), with different prompts
- **Base64 Image Processing**: Images converted to base64 for API transmission
- **Custom Gradient UI**: Dark theme with purple/pink gradient backgrounds
- **Responsive Localization**: Dynamic language switching with immediate UI updates
- **Platform-specific Ad IDs**: Separate test and production AdMob configurations

## API & Configuration

### OpenAI Integration
- Model: GPT-4 Turbo with vision capabilities
- Specialized prompts for Korean and English readings
- Token limits: 1500 (single image), 2000 (dual image)
- Detailed prompts including age predictions, career suggestions, and life period analysis

### AdMob Configuration
- Test mode enabled for development
- Banner ads on HomeScreen
- Interstitial ads shown after fortune readings
- Platform-specific ad unit IDs in `AdService`

### Supabase Integration
- Anonymous authentication for user reports
- Report storage with timestamps and metadata
- Configuration in `lib/config/supabase_config.dart`

## Build & Release

### Android Release Build
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS Release Build
```bash
cd ios && pod install
flutter build ios --release --no-codesign
# Then use Xcode for signing and distribution
```

## Testing Strategy

- Widget tests in `test/widget_test.dart`
- Physical device testing required for:
  - Camera permissions and functionality
  - Gallery image selection
  - AdMob ad display
  - API integration with real endpoints