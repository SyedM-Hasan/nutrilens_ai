---
trigger: always_on
description: Flutter testing guidelines and best practices for NutriLens AI
---

# Flutter Testing Rules (NutriLens AI)

## Overview

Three test types: **Unit** (Business logic), **Widget** (UI components), **Integration** (End-to-end flows).

## Test Organization

```
test/
├── unit/          # Providers, Models, Repositories
├── widget/        # Screens, Custom Widgets
└── integration/   # Critical User Flows (Scanner -> Analysis -> Confirm)
```

## Unit Tests

Test providers and business logic in isolation. Use `ProviderContainer` for Riverpod logic.

```dart
test('Scanner should start in idle state', () {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  
  final state = container.read(foodScannerProvider);
  expect(state, const ScannerState.idle());
});
```

### Mocking ML Components
Mock ML Kit and TFLite dependencies using `mocktail` or `mockito` to provide predictable results for testing the deconstructor logic.

```dart
class MockScannerService extends Mock implements ScannerService {}

// Override in test setup
container = ProviderContainer(
  overrides: [
    scannerServiceProvider.overrideWithValue(mockScanner),
  ],
);
```

## Widget Tests

Verify UI rendering and interactions. Use `ProviderScope` to override providers for specific states.

```dart
testWidgets('Should show "Verification Required" when AI confidence is low', (tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        analysisResultProvider.overrideWith((ref) => LowConfidenceResult()),
      ],
      child: const MaterialApp(home: VerificationScreen()),
    ),
  );
  
  expect(find.text('Verification Required'), findsOneWidget);
});
```

## Integration Tests

Test full flows on real devices/emulators. Focus on the core value proposition: "Scan -> Verify -> Log".

```dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Full nutritional logging flow', (tester) async {
    // 1. Scan image
    // 2. Wait for deconstruction
    // 3. Confirm ingredients
    // 4. Verify dashboard update
  });
}
```

## Best Practices
- **AAA Pattern**: Arrange, Act, Assert.
- **Provider State**: Use `overrides` to test different UI states without hitting real APIs.
- **Async Tests**: Use `pumpAndSettle()` and `expectLater`.
- **Goldens**: Use screenshot testing for complex dashboards/charts.

## Packages
- `mocktail`: Mocking without code generation.
- `integration_test`: Flutter core integration tests.
- `golden_toolkit`: For visual regression.
- `flutter_riverpod`: For provider testing utilities.
