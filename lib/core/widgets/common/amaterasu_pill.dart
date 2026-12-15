// Pillole dell'app (passo 6f del 15/12/2026): AmaterasuPill informativa con
// icona (durata, città, categoria) e AmaterasuStatusPill di stato (verde,
// ambra, rossa o neutra, con icona). Stessi bordi e raggi ovunque.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

enum AmaterasuPillTone { good, warning, bad, neutral }

class AmaterasuPill extends StatelessWidget {
  const AmaterasuPill({
    super.key,
    required this.icon,
    required this.text,
    this.color = AmaterasuColors.textSecondary,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AmaterasuSpacing.sm,
      vertical: AmaterasuSpacing.xs,
    ),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: AmaterasuSpacing.xs),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: color, fontSize: AmaterasuTextSize.label),
          ),
        ),
      ],
    ),
  );
}

class AmaterasuStatusPill extends StatelessWidget {
  const AmaterasuStatusPill({
    super.key,
    required this.tone,
    required this.text,
  });

  final AmaterasuPillTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (tone) {
      AmaterasuPillTone.good => (
        Icons.check_circle_rounded,
        AmaterasuColors.success,
      ),
      AmaterasuPillTone.warning => (
        Icons.schedule_rounded,
        AmaterasuColors.accentAmber,
      ),
      AmaterasuPillTone.bad => (Icons.error_rounded, AmaterasuColors.error),
      AmaterasuPillTone.neutral => (
        Icons.circle_outlined,
        AmaterasuColors.textSecondary,
      ),
    };
    return Semantics(
      label: text,
      child: ExcludeSemantics(
        child: AmaterasuPill(icon: icon, text: text, color: color),
      ),
    );
  }
}
