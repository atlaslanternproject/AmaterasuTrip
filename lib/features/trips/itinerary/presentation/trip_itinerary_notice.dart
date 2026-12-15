// Avviso solo informativo dell'Itinerario (es. due voci a meno di un'ora
// di distanza): icona e testo nel colore oro, nessun blocco.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripItineraryNotice extends StatelessWidget {
  const TripItineraryNotice({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.info_rounded
              : Icons.info_outline),
          size: 18,
          color: AmaterasuColors.accentGold,
        ),
        const SizedBox(width: AmaterasuSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: AmaterasuColors.accentGold),
          ),
        ),
      ],
    ),
  );
}
