// Una riga del riepilogo "Controlla e salva" della Nuova spesa (giro 14,
// punto 1): etichetta piccola sopra, valore sotto, su più righe se serve.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class SpeseV2SummaryLine extends StatelessWidget {
  const SpeseV2SummaryLine({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        Text(
          value.isEmpty ? '—' : value,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}
