// Riga della spesa collegata in fondo alle card (giro 14, punto 12):
// icona e testo sulla stessa riga (il testo va a capo accanto all'icona),
// il pulsante "Vedi spesa" sotto, allineato a sinistra senza rientro.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripSectionExpenseRow extends StatelessWidget {
  const TripSectionExpenseRow({
    super.key,
    required this.icon,
    required this.line,
    required this.action,
  });

  final Widget icon;
  final Widget line;
  final Widget action;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          icon,
          const SizedBox(width: AmaterasuSpacing.sm),
          Expanded(child: line),
        ],
      ),
      const SizedBox(height: AmaterasuSpacing.xs),
      action,
    ],
  );
}

/// "Vedi spesa" without the inner padding, so it starts at the left edge.
ButtonStyle tripSectionExpenseActionStyle() => TextButton.styleFrom(
  padding: EdgeInsets.zero,
  minimumSize: const Size(0, 40),
  tapTargetSize: MaterialTapTargetSize.padded,
  alignment: Alignment.centerLeft,
);
