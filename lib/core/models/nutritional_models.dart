import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutritional_models.freezed.dart';
part 'nutritional_models.g.dart';

@freezed
abstract class NutritionalData with _$NutritionalData {
  const NutritionalData._();

  const factory NutritionalData({
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
    double? fiber,
    double? sodium,
    double? sugar,
  }) = _NutritionalData;

  factory NutritionalData.fromJson(Map<String, dynamic> json) =>
      _$NutritionalDataFromJson(json);
}

@freezed
abstract class Ingredient with _$Ingredient {
  const Ingredient._();

  const factory Ingredient({
    required String name,
    required double quantity,
    required String unit,
    required NutritionalData nutritionalData,
    @Default(false) bool isHidden,
  }) = _Ingredient;

  factory Ingredient.fromJson(Map<String, dynamic> json) =>
      _$IngredientFromJson(json);
}

@freezed
abstract class Meal with _$Meal {
  const Meal._();

  const factory Meal({
    required String id,
    required String name,
    required DateTime timestamp,
    required List<Ingredient> ingredients,
    String? imageUrl,
    @Default(0.0) double confidence,
  }) = _Meal;

  factory Meal.fromJson(Map<String, dynamic> json) => _$MealFromJson(json);

  // Helper to get total nutritional data
  NutritionalData get totalNutrition {
    double calories = 0;
    double protein = 0;
    double carbs = 0;
    double fat = 0;

    for (var ingredient in ingredients) {
      calories += ingredient.nutritionalData.calories;
      protein += ingredient.nutritionalData.protein;
      carbs += ingredient.nutritionalData.carbs;
      fat += ingredient.nutritionalData.fat;
    }

    return NutritionalData(
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
    );
  }
}
