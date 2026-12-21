// Barra di avanzamento di AmaterasuStepper ("Passo N di M · nome" e la
// linea arancio) e la riga "cosa manca" sotto Avanti, spostate in un file
// loro nell'ottavo giro per tenere corto il componente dei passi.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class AmaterasuStepperProgress extends StatelessWidget {
  const AmaterasuStepperProgress({
    super.key,
    required this.keyPrefix,
    required this.text,
    required this.value,
  });

  final String keyPrefix;
  final String text;
  final double value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.lg),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          key: Key('$keyPrefix-step'),
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.label,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.xs),
        LinearProgressIndicator(
          value: value,
          color: AmaterasuColors.accentBudget,
          backgroundColor: AmaterasuColors.surfaceWarm,
        ),
      ],
    ),
  );
}

/// What is missing, under a grey "Avanti" (ottavo giro, blocco A).
class AmaterasuStepperMissing extends StatelessWidget {
  const AmaterasuStepperMissing({
    super.key,
    required this.keyPrefix,
    required this.text,
  });

  final String keyPrefix;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      0,
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm2,
    ),
    child: Text(
      text,
      key: Key('$keyPrefix-missing'),
      textAlign: TextAlign.end,
      style: const TextStyle(
        color: AmaterasuColors.textSecondary,
        fontSize: AmaterasuTextSize.bodySmall,
      ),
    ),
  );
}
