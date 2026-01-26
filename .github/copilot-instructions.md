# AI Coding Agent Instructions - Expense Tracker App

## Project Overview
A Flutter mobile expense tracking application targeting Android, iOS, macOS, Linux, and Windows platforms. Currently in early-stage development with baseline Flutter boilerplate.

## Architecture Patterns

### Widget Structure
- **Root widget**: `MyApp` (StatelessWidget in [main.dart](lib/main.dart)) - configures Material Design theme and navigation
- **Home page**: `MyHomePage` (StatefulWidget) - demonstrates stateful UI with Material Scaffold pattern
- Use `MaterialApp` for routing and theme configuration
- Material 3 design system enabled (`useMaterial3: true`)
- Default color scheme: `deepPurple` seed color (customize via [main.dart](main.dart#L27))

### State Management
Currently uses basic Flutter `setState()` pattern. When expanding functionality:
- Consider Provider or Riverpod for complex multi-screen state sharing
- Keep business logic separate from UI layer in dedicated service/model classes

## Development Workflows

### Build & Run Commands
```bash
flutter run              # Debug mode on default device
flutter run -d <device> # Specify target device (see `flutter devices`)
flutter run --release   # Production build
flutter run --profile   # Profile mode for performance analysis
```

### Testing
- Unit tests: `flutter test` (test files in `/test` directory)
- Widget tests: Use `testWidgets()` with `WidgetTester`
- Lint analysis: `flutter analyze` (configured via [analysis_options.yaml](analysis_options.yaml))

### Hot Reload
- Save changes to trigger hot reload (preserves app state)
- Use hot restart (`flutter run` + press `R`) to reset state when needed

## Project Configuration

### Dart SDK Version
- **Minimum**: 3.2.5
- **Maximum**: <4.0.0
- Target: Dart 3.x stable features

### Dependencies
- **Core**: Flutter framework only (Material widgets)
- **Dev**: flutter_lints v2.0+ for code analysis
- Add dependencies via [pubspec.yaml](pubspec.yaml) then run `flutter pub get`

## Code Organization Guidance

### Naming Conventions
- Dart/Flutter follow camelCase for variables/methods, PascalCase for classes
- Private members prefixed with `_` (e.g., `_counter`)
- Widget files named lowercase with underscores (e.g., `expense_list.dart`)

### File Structure (Recommended for Growth)
```
lib/
  main.dart              # App entry, MyApp root widget
  screens/               # Full-screen pages (e.g., home_screen.dart)
  widgets/               # Reusable UI components
  models/                # Data classes, enums
  services/              # Business logic, API calls
  utils/                 # Helpers, constants
```

### Linting & Analysis
- Configuration in [analysis_options.yaml](analysis_options.yaml) - extends `package:flutter_lints/flutter.yaml`
- Disable specific rules with `// ignore: rule_name` comments if justified
- Run `flutter analyze` before commits

## Cross-Platform Considerations
- **Android**: Gradle-based build in [android/](android/) - uses `build.gradle` files
- **iOS**: Xcode project in [ios/](ios/) - requires cocoapods for dependencies
- **Web**: Flutter web support (index.html in [web/](web/))
- **Desktop** (macOS, Linux, Windows): Use platform-specific configuration files
- Platform-specific code: Use `defaultTargetPlatform` or `Platform.isAndroid` conditionals

## Common Patterns to Follow

1. **Const Constructor Usage**: Mark widgets as `const` when possible for optimization
2. **Theme Access**: Use `Theme.of(context)` to access Material theme colors/typography
3. **BuildContext**: Always available in widget build methods; use for navigation/theme access
4. **Image Assets**: Configure in [pubspec.yaml](pubspec.yaml) under `flutter.assets` section (uncomment examples)

## Performance Optimization Notes
- Flutter hot reload enabled by default - excellent for iteration
- Profile mode (`flutter run --profile`) for benchmarking
- DevTools: `flutter pub global activate devtools` then `devtools` for performance profiling
