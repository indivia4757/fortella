# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter mobile application project named "foretuneai" - an AI-powered fortune telling app that analyzes palm reading and face reading photos using ChatGPT API. Users can capture or select photos from gallery to get personalized fortune readings in Korean.

## Development Commands

**Prerequisites:** Ensure Flutter SDK is installed and available in PATH.

### Core Development Commands
- `flutter run` - Run the app in debug mode
- `flutter run --release` - Run the app in release mode
- `flutter hot-reload` - Apply code changes without restarting (press 'r' in terminal)
- `flutter hot-restart` - Restart the app (press 'R' in terminal)

### Build Commands
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build for iOS (requires macOS with Xcode)
- `flutter build web` - Build for web platform

### Testing and Analysis
- `flutter test` - Run all unit and widget tests
- `flutter analyze` - Run static code analysis with Dart linter
- `flutter pub get` - Install/update dependencies from pubspec.yaml
- `flutter pub upgrade` - Upgrade dependencies to latest compatible versions

### Development Tools
- `flutter doctor` - Check Flutter installation and dependencies
- `flutter devices` - List connected devices for testing
- `flutter logs` - Show device logs

## Architecture

### Project Structure
- `lib/main.dart` - Main application entry point
- `lib/screens/home_screen.dart` - Main landing page
- `lib/screens/fortune_screen.dart` - Fortune analysis screen
- `lib/services/chatgpt_service.dart` - ChatGPT API integration
- `lib/services/image_service.dart` - Image handling utilities
- `test/` - Widget and unit tests
- `android/` - Android permissions and configuration
- `ios/` - iOS permissions and configuration

### Key Components
- **MyApp**: Root MaterialApp widget with custom theming and navigation setup
- **HomeScreen**: Main landing page with fortune type selection (palm/face reading)
- **FortuneScreen**: Image capture and fortune analysis screen
- **ChatGPTService**: Service for communicating with OpenAI API
- **ImageService**: Service for camera/gallery image handling

### Dependencies
- `cupertino_icons` - iOS-style icons
- `flutter_lints` - Recommended linting rules for Flutter
- `image_picker` - Camera and gallery image selection
- `camera` - Camera functionality
- `http` - HTTP requests for ChatGPT API
- `dio` - Advanced HTTP client
- `image` - Image processing utilities
- `path_provider` - File system path access

### Platform Support
- Android: Camera/storage permissions in AndroidManifest.xml
- iOS: Camera/photo library permissions in Info.plist with Korean descriptions
- Both platforms configured for image capture and API access

## API Configuration

- ChatGPT API key is configured in `lib/services/chatgpt_service.dart`
- Uses GPT-4 Vision Preview model for image analysis
- Korean prompts for palm reading and face reading analysis

## Testing Strategy
- Widget tests are located in `test/widget_test.dart`
- Uses `flutter_test` framework for widget testing
- Test camera permissions and API integration on physical devices