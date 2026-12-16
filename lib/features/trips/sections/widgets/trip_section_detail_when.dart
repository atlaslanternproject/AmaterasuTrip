// Riga delle date nella scheda di un elemento (giro 2 del 16/12): una
// riga per orario, la partenza sopra e l'arrivo sotto, sempre a capo
// dentro il pannello (niente testo che esce dal bordo).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Dates and times, one per line (departure above, arrival below), always
/// wrapping inside the panel (giro 2).
class TripSectionDetailWhen extends StatelessWidget {
  const TripSectionDetailWhen({
    super.key,
    required this.keyPrefix,
    required this.text,
  });

  final String keyPrefix;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    key: Key('$keyPrefix-detail-when'),
    padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, part) in text.split(' → ').indexed)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                i == 0
                    ? Icons.schedule_rounded
                    : Icons.subdirectory_arrow_right_rounded,
                size: AmaterasuSpacing.md,
                color: AmaterasuColors.accentGold,
              ),
              const SizedBox(width: AmaterasuSpacing.xs),
              Expanded(
                child: Text(
                  part,
                  style: const TextStyle(
                    color: AmaterasuColors.accentGold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
      ],
    ),
  );
}
