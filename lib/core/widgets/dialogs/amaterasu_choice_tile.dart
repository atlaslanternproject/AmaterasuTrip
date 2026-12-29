// Una scelta dei popup "cosa vuoi fare" (Al volo, Aggiungi voce): cerchio
// con l'icona nel colore di accento, nome e, se c'è, una riga di aiuto.
// Un solo aspetto per tutti questi popup (giro 20, D21).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

class AmaterasuChoiceTile extends StatelessWidget {
  const AmaterasuChoiceTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    leading: CircleAvatar(
      backgroundColor: AmaterasuColors.accentBudget.withValues(alpha: 0.15),
      child: Icon(icon, color: AmaterasuColors.accentBudget),
    ),
    title: Text(
      title,
      style: const TextStyle(color: AmaterasuColors.textPrimary),
    ),
    subtitle: subtitle == null
        ? null
        : Text(
            subtitle!,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
  );
}
