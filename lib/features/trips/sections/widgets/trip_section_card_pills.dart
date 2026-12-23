// Card delle sezioni con pillole (passo 6f, amaterasuCardPillsEnabled): le
// righe brevi (durata, città, orario, categoria) diventano pillole con
// icona in fila; note, importi e righe lunghe restano righe come oggi.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_pill.dart';
import 'trip_section_card_parts.dart';
import 'trip_section_entry.dart';

/// Longest text shown as a pill.
const tripSectionPillMaxLength = 28;

bool _isPill(TripSectionLine line) =>
    !line.formatted &&
    line.money == null &&
    line.text.length <= tripSectionPillMaxLength;

/// The lines of a card: short ones as a row of pills, then the others.
List<Widget> tripSectionPillsAndLines(List<TripSectionLine> lines) {
  final pills = lines.where(_isPill).toList();
  return [
    if (pills.isNotEmpty)
      Padding(
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Wrap(
          spacing: AmaterasuSpacing.xs,
          runSpacing: AmaterasuSpacing.xs,
          children: [
            for (final line in pills)
              AmaterasuPill(key: line.key, icon: line.icon, label: line.text),
          ],
        ),
      ),
    for (final line in lines)
      if (!_isPill(line)) TripSectionCardLine(line),
  ];
}
