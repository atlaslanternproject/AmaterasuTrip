// Voce e titolo di gruppo delle barre laterali (passo 6r, comune dalle
// fondamenta 2.0.0 alla barra del viaggio e a quella globale): icona e nome
// in riga, voce attiva con fondo ambra leggero.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class AmaterasuSideBarTile extends StatelessWidget {
  const AmaterasuSideBarTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  /// A short hint on the right (e.g. the shortcut "Ctrl K").
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? AmaterasuColors.accentOrangeLight
        : AmaterasuColors.textSecondary;
    final hint = trailing;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.sm,
        vertical: AmaterasuSpacing.legacy2,
      ),
      child: Material(
        color: selected
            ? AmaterasuColors.borderAccent.withValues(alpha: 0.35)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        child: InkWell(
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.sm2,
              vertical: AmaterasuSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: AmaterasuSpacing.sm2),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected
                          ? AmaterasuColors.textPrimary
                          : AmaterasuColors.textSecondary,
                      fontSize: AmaterasuTextSize.body,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
                if (hint != null)
                  Text(
                    hint,
                    style: const TextStyle(
                      color: AmaterasuColors.textMuted,
                      fontSize: AmaterasuTextSize.label,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AmaterasuSideBarGroupTitle extends StatelessWidget {
  const AmaterasuSideBarGroupTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm2,
      AmaterasuSpacing.md,
      AmaterasuSpacing.xs,
    ),
    child: Text(
      title.toUpperCase(),
      style: const TextStyle(
        color: AmaterasuColors.accentGold,
        fontSize: AmaterasuTextSize.label,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.8,
      ),
    ),
  );
}
