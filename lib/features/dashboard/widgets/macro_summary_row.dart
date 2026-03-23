import 'package:flutter/material.dart';
import '../../../core/models/nutritional_models.dart';

class MacroSummaryRow extends StatelessWidget {
  final NutritionalData consumed;
  final NutritionalData goal;

  const MacroSummaryRow({
    super.key,
    required this.consumed,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _MacroIndicator(
          label: 'Protein',
          current: consumed.protein,
          goal: goal.protein,
          unit: 'g',
          color: const Color(0xFFE27D60),
        ),
        _MacroIndicator(
          label: 'Carbs',
          current: consumed.carbs,
          goal: goal.carbs,
          unit: 'g',
          color: const Color(0xFF85DCB0),
        ),
        _MacroIndicator(
          label: 'Fat',
          current: consumed.fat,
          goal: goal.fat,
          unit: 'g',
          color: const Color(0xFFE8A87C),
        ),
      ],
    );
  }
}

class _MacroIndicator extends StatelessWidget {
  final String label;
  final double current;
  final double goal;
  final String unit;
  final Color color;

  const _MacroIndicator({
    required this.label,
    required this.current,
    required this.goal,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = current / goal;

    return Column(
      children: [
        SizedBox(
          width: 64,
          height: 64,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: progress,
                backgroundColor: color.withValues(alpha: 0.1),
                color: color,
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
              ),
              Text(
                '${current.toInt()}',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          'Goal: ${goal.toInt()}$unit',
          style: theme.textTheme.labelSmall?.copyWith(
            fontSize: 10,
            color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
