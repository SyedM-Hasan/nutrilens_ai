# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

NutriLens AI is a Flutter mobile app for nutritional analysis using Computer Vision. It identifies food from images, deconstructs dishes into ingredients, and provides caloric breakdowns with a human-in-the-loop verification system.

## Common Commands

```bash
# Dependencies
flutter pub get

# Code generation (Riverpod, Freezed, JSON serialization)
dart run build_runner build --delete-conflicting-outputs

# Analysis & formatting
dart analyze
dart format .
dart fix --apply

# Run tests
flutter test                          # All tests
flutter test test/unit/               # Unit tests only
flutter test test/widget/             # Widget tests only
flutter test test/integration/        # Integration tests only
flutter test test/unit/some_test.dart # Single test file

# Build
flutter build apk --release
flutter build appbundle --release
flutter build ios --release

# Run app
flutter run
```

## Architecture & Stack

- **State Management**: Riverpod with code generation (`riverpod_generator`, `riverpod_annotation`)
- **Routing**: GoRouter
- **Networking**: Dio
- **Local Storage**: sqflite (structured data), get_storage (key-value)
- **ML/CV**: Google ML Kit for object detection, TFLite for semantic segmentation
- **Charts**: fl_chart
- **Serialization**: Freezed + json_serializable with build_runner code generation
- **Linting**: flutter_lints + riverpod_lint + custom_lint

## Key Conventions

### Dart Style
- Line width: 80 characters, 2-space indentation
- Naming: `PascalCase` (classes), `snake_case` (files), `camelCase` (variables/functions)
- Riverpod: Providers/Notifiers use `Provider`/`Notifier` suffix
- Import order: Dart SDK → Flutter → packages → project imports
- Use `final` by default, avoid `dynamic`, use null safety
- Use `debugPrint()` not `print()`
- Files under 300 lines, classes under 200, methods under 50

### Flutter Rules
- No hardcoded strings (use l10n), colors (use `Theme.of(context).colorScheme`), or dimensions (use named constants)
- Material Design 3 tokens
- Use `ConsumerWidget` (Riverpod), `const` constructors, `SafeArea`
- ML models must run in separate Isolates to maintain 60fps
- Always present "Ground Truth" modal after AI analysis for user verification

### Testing
- Test directories: `test/unit/`, `test/widget/`, `test/integration/`
- AAA pattern (Arrange, Act, Assert)
- Use `ProviderContainer` for unit testing Riverpod, `ProviderScope` with overrides for widget tests
- Packages: `mocktail` for mocking, `golden_toolkit` for golden tests
- Core flow to integration test: Scan → Verify → Log

## Git Conventions

- **Project slug**: AERO
- Branch naming: `type/AERO-TICKET_NUMBER-hyphenated-description` (e.g., `feature/AERO-123-add-location-search`)
- Release branches: `release/1.2.3`
- Commit messages: `AERO-TICKET_NUMBER: message` (single line)
- Never run git commands without explicit user approval

## Task Workflow

Follow `.agent/rules/single-task-workflow.md`: gather requirements → branch setup → plan (save to `./docs/`, wait for approval) → implement → test → verify → finalize.

## External Resources

- **Trello board**: https://trello.com/b/z8XwZF3U/nutrilens-ai-kanban
- **Stitch designs**: https://stitch.withgoogle.com/projects/16830976991052374547
