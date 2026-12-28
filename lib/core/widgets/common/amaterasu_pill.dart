// Pillola informativa con icona (durata, città, categoria...), nello
// stile delle pillole della card della bucket list: fondo scuro caldo,
// icona e testo piccoli.

import 'package:flutter/material.dart';

import '../../theme/amaterasu_colors.dart';
import '../../theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class AmaterasuPill extends StatelessWidget {
  const AmaterasuPill({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  final IconData icon;
  final String label;

  /// Icon and text colour; soft icon and cream text when null.
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AmaterasuSpacing.legacy10,
      vertical: AmaterasuSpacing.legacy7,
    ),
    decoration: BoxDecoration(
      color: AmaterasuColors.surfacePill,
      borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color ?? AmaterasuColors.textPill),
        const SizedBox(width: AmaterasuSpacing.legacy6),
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: color ?? AmaterasuColors.textCream,
              fontSize: AmaterasuTextSize.label,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    ),
  );
}
