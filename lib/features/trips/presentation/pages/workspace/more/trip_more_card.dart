// Card di una voce di "Altro" (icona, titolo, sottotitolo, freccia):
// spostata senza cambiamenti dalla pagina, la usano l'elenco di oggi e la
// griglia a gruppi del passo 6h.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'trip_more_items.dart';

class TripMoreCard extends StatelessWidget {
  const TripMoreCard({super.key, required this.item, required this.onTap});

  final TripMoreItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AmaterasuColors.surfaceWarm,
      borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        child: Container(
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
            border: Border.all(
              color: AmaterasuColors.borderAccent.withValues(alpha: 0.6),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: AmaterasuColors.accentBudget.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                ),
                child: Icon(
                  item.icon,
                  color: AmaterasuColors.accentBudget,
                  size: 24,
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontSize: AmaterasuTextSize.legacy16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.legacy3),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                        fontSize: AmaterasuTextSize.bodySmall,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy10),
              const Icon(
                Icons.chevron_right_rounded,
                color: AmaterasuColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
