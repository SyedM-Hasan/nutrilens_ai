import 'package:flutter/material.dart';

enum MacroStatus { withinGoal, excess }

class MacroChip extends StatelessWidget {
  final String label;
  final MacroStatus status;

  const MacroChip({
    super.key,
    required this.label,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = status == MacroStatus.withinGoal
        ? colorScheme.secondaryContainer
        : colorScheme.errorContainer;
    final textColor = status == MacroStatus.withinGoal
        ? colorScheme.onSecondaryContainer
        : colorScheme.onErrorContainer;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
