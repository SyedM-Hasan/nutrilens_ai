// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nutritional_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NutritionalData _$NutritionalDataFromJson(Map<String, dynamic> json) =>
    _NutritionalData(
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
      fiber: (json['fiber'] as num?)?.toDouble(),
      sodium: (json['sodium'] as num?)?.toDouble(),
      sugar: (json['sugar'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$NutritionalDataToJson(_NutritionalData instance) =>
    <String, dynamic>{
      'calories': instance.calories,
      'protein': instance.protein,
      'carbs': instance.carbs,
      'fat': instance.fat,
      'fiber': instance.fiber,
      'sodium': instance.sodium,
      'sugar': instance.sugar,
    };

_Ingredient _$IngredientFromJson(Map<String, dynamic> json) => _Ingredient(
  name: json['name'] as String,
  quantity: (json['quantity'] as num).toDouble(),
  unit: json['unit'] as String,
  nutritionalData: NutritionalData.fromJson(
    json['nutritionalData'] as Map<String, dynamic>,
  ),
  isHidden: json['isHidden'] as bool? ?? false,
);

Map<String, dynamic> _$IngredientToJson(_Ingredient instance) =>
    <String, dynamic>{
      'name': instance.name,
      'quantity': instance.quantity,
      'unit': instance.unit,
      'nutritionalData': instance.nutritionalData,
      'isHidden': instance.isHidden,
    };

_Meal _$MealFromJson(Map<String, dynamic> json) => _Meal(
  id: json['id'] as String,
  name: json['name'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  ingredients: (json['ingredients'] as List<dynamic>)
      .map((e) => Ingredient.fromJson(e as Map<String, dynamic>))
      .toList(),
  imageUrl: json['imageUrl'] as String?,
  confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$MealToJson(_Meal instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'timestamp': instance.timestamp.toIso8601String(),
  'ingredients': instance.ingredients,
  'imageUrl': instance.imageUrl,
  'confidence': instance.confidence,
};
