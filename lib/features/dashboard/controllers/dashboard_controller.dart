import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/models/nutritional_models.dart';

part 'dashboard_controller.g.dart';

@riverpod
class DashboardController extends _$DashboardController {
  @override
  FutureOr<DashboardState> build() async {
    // Initial state with some dummy data for the prototype
    return DashboardState(
      dailyGoal: const NutritionalData(
        calories: 2200,
        protein: 160,
        carbs: 220,
        fat: 70,
      ),
      consumed: const NutritionalData(
        calories: 1450,
        protein: 95,
        carbs: 140,
        fat: 45,
      ),
      meals: [
        Meal(
          id: '1',
          name: 'Grilled Chicken Salad',
          timestamp: DateTime.now().subtract(const Duration(hours: 4)),
          ingredients: [], // Simplified for now
          confidence: 0.98,
        ),
        Meal(
          id: '2',
          name: 'Oatmeal with Berries',
          timestamp: DateTime.now().subtract(const Duration(hours: 8)),
          ingredients: [],
          confidence: 0.95,
        ),
      ],
    );
  }

  void addMeal(Meal meal) {
    final currentState = state.value;
    if (currentState == null) return;

    final newConsumed = NutritionalData(
      calories: currentState.consumed.calories + meal.totalNutrition.calories,
      protein: currentState.consumed.protein + meal.totalNutrition.protein,
      carbs: currentState.consumed.carbs + meal.totalNutrition.carbs,
      fat: currentState.consumed.fat + meal.totalNutrition.fat,
    );

    state = AsyncData(currentState.copyWith(
      consumed: newConsumed,
      meals: [meal, ...currentState.meals],
    ));
  }
}

class DashboardState {
  final NutritionalData dailyGoal;
  final NutritionalData consumed;
  final List<Meal> meals;

  DashboardState({
    required this.dailyGoal,
    required this.consumed,
    required this.meals,
  });

  DashboardState copyWith({
    NutritionalData? dailyGoal,
    NutritionalData? consumed,
    List<Meal>? meals,
  }) {
    return DashboardState(
      dailyGoal: dailyGoal ?? this.dailyGoal,
      consumed: consumed ?? this.consumed,
      meals: meals ?? this.meals,
    );
  }
}
