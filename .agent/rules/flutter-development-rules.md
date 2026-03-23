---
trigger: always_on
---

# Flutter Development Rules (NutriLens AI)

## General Rules

We use **Riverpod** (with Generators) for state management and dependency injection, and **GoRouter** for routing. Follow Riverpod official patterns. All widgets, utility classes, and helper functions must be reusable.

### No Hardcoding Policy

Nothing in pages/widgets should be hardcoded:
- **Strings**: Use `l10n` or constants.
- **Colors**: `Theme.of(context).colorScheme.*`
- **Dimensions**: Named constants for spacing/padding.
- **Style**: Never hardcode hex colors in UI code.

## Riverpod & GoRouter Usage

### Providers (Generator Pattern)
Prefer `@riverpod` over manual provider definitions. This ensures better type safety and auto-disposal.

```dart
@riverpod
class FoodScanner extends _$FoodScanner {
  @override
  FutureOr<ScannerState> build() {
    return const ScannerState.idle();
  }
}
```

### Reactive UI
- Use `ref.watch()` for rebuilding on changes.
- Use `ref.listen()` for side effects (e.g., showing a dialog on error).
- Scope `ref.watch()` to specific properties using `.select()` to minimize rebuilds.

### Routing
Use `GoRouter` for navigation. Define routes centrally.
```dart
context.go('/scanner');
context.push('/analysis-result', extra: nutritionalData);
```

## AI/ML Processing & Performance

### Background Inference
**CRITICAL**: Heavy ML models (Semantic Segmentation, YOLOv8) MUST run in a separate **Isolate** or background thread to maintain 60fps UI responsiveness.

```dart
// Use Flutter's compute or worker isolates
final result = await compute(runInference, imageBytes);
```

### Real-time Optimization
- Use `camera` streams efficiently.
- Avoid memory leaks with large image buffers; ensure `InputImage` buffers are disposed.
- Throttle/Debounce processing during live previews to avoid thermal throttling.

## Nutritional Accuracy & Verification (HITL)

### The Verification Layer
Always present the "Ground Truth" modal after AI analysis.
- **User Confirmation**: The user must explicitly confirm ingredients and quantities.
- **Missing Variables**: Prompt for hidden high-calorie variables (Cooking oils, sugars, dressings).

### Recursive Data Structures
Handle "Combined Dishes" using recursive models that can be deconstructed into constituent ingredients.

## UI Layer

### Widgets & Design System
- Use **Material Design 3** tokens.
- Keep screens in `features/<feature>/views/`.
- Prefer `ConsumerWidget` or `HookConsumerWidget`.
- Use `const` constructors wherever possible.

### Responsive & Adaptive
- Use `SafeArea` for notched devices.
- Design for both iOS and Android specifics (e.g., Back button behavior).
- Use `LayoutBuilder` for tablet vs mobile support.

## Cleanup & Quality
- Run `dart analyze` regularly.
- Keep imports organized.
- Ensure 100% `const` usage where applicable.

```bash
dart analyze
dart format .
dart fix --apply
```
