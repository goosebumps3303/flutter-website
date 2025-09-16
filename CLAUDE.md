# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter web application project (`my_flutter_website`) built with Flutter SDK 3.10.0+ beta. It's configured as a multi-platform Flutter app with support for web, Android, and iOS platforms.

## Common Development Commands

### Building and Running
- `flutter run -d web-server` - Run the app for web development
- `flutter run -d chrome` - Run the app in Chrome browser
- `flutter build web` - Build for web deployment
- `flutter build apk` - Build Android APK
- `flutter build ios` - Build for iOS (requires macOS)

### Testing and Quality Assurance
- `flutter test` - Run all widget tests
- `flutter analyze` - Run static analysis and linting
- `flutter pub get` - Install/update dependencies
- `flutter pub upgrade` - Upgrade dependencies to latest compatible versions
- `flutter pub outdated` - Check for outdated dependencies

### Development Workflow
- `flutter hot reload` (or press 'r' in terminal) - Hot reload during development
- `flutter hot restart` (or press 'R' in terminal) - Hot restart to reset app state
- `flutter clean` - Clean build artifacts when having build issues

## Architecture and Structure

### Core Application Structure
- **Entry Point**: `lib/main.dart` contains the main application with `MyApp` root widget
- **Material Design**: Uses Material Design components with a purple color scheme
- **State Management**: Currently uses basic StatefulWidget pattern with setState()
- **Navigation**: Single-page app structure with MaterialApp routing

### Platform Configuration
- **Web**: Configured with PWA manifest (`web/manifest.json`) supporting standalone display mode
- **Android**: Standard Flutter Android configuration in `android/` directory
- **iOS**: Standard Flutter iOS configuration in `ios/` directory

### Development Environment
- **Linting**: Uses `flutter_lints` package with standard Flutter lint rules
- **Analysis**: Configured via `analysis_options.yaml` with standard Flutter recommendations
- **Dependencies**: Minimal setup with only core Flutter SDK and Cupertino icons

### Testing Structure
- **Widget Tests**: Located in `test/` directory
- **Test Framework**: Uses `flutter_test` package for widget testing
- **Coverage**: Basic smoke test for counter functionality in place

## Development Guidelines

### Code Style
- Follow the existing Material Design patterns
- Use StatelessWidget for static UI components
- Use StatefulWidget with setState() for local state management
- Maintain consistent widget structure with proper key usage

### Testing
- Run `flutter test` before committing changes
- Ensure all widget tests pass
- Add widget tests for new UI components
- Use `flutter analyze` to catch potential issues

### Multi-Platform Considerations
- Test web functionality with `flutter run -d web-server`
- Consider responsive design for different screen sizes
- Ensure PWA functionality works correctly for web deployment
- Test on different platforms when making significant changes