// Etichetta di stato colorata (verde, ambra, rossa, neutra o un colore a
// scelta) con icona facoltativa: sfondo e bordo del colore, come le
// etichette di stato delle sezioni e degli alloggi.

import 'package:flutter/material.dart';

import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';

enum AmaterasuStatusTone { success, warning, error, neutral }

class AmaterasuStatusPill extends StatelessWidget {
  const AmaterasuStatusPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  /// A pill with the colour of [tone].
  AmaterasuStatusPill.tone({
    super.key,
    required this.label,
    required AmaterasuStatusTone tone,
    this.icon,
  }) : color = switch (tone) {
         AmaterasuStatusTone.success => AmaterasuColors.success,
         AmaterasuStatusTone.warning => AmaterasuColors.accentAmber,
         AmaterasuStatusTone.error => AmaterasuColors.error,
         AmaterasuStatusTone.neutral => AmaterasuColors.textSecondary,
       };

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    excludeSemantics: true,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
