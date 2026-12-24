// Viaggiatori: una riga "etichetta - valore" della scheda di un membro.
// Giro 14 (punto 18): se le due parti non stanno su una riga il valore va
// sotto, intero, invece di spezzare una parola come "Organizzatore".

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class TripTravellersInfoRow extends StatelessWidget {
  const TripTravellersInfoRow({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: AmaterasuSpacing.sm2,
      runSpacing: AmaterasuSpacing.xs,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.label,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.bodySmall,
            height: 1.3,
          ),
        ),
      ],
    ),
  );
}
