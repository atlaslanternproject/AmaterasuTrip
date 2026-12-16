// Tutte le voci di una checklist nella sua scheda (pannello info sul
// computer, giro 2 del 16/12): sola lettura, in ordine, con la spunta e la
// quantità. Per spuntare si apre la checklist.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';

class TripChecklistSheetEntries extends StatelessWidget {
  const TripChecklistSheetEntries({super.key, required this.list});

  final TripChecklist list;

  @override
  Widget build(BuildContext context) {
    final entries = list.entries.values.toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    return Padding(
      key: Key('checklist-sheet-${list.id}'),
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final e in entries)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AmaterasuSpacing.xs,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    e.done
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    size: AmaterasuSpacing.lg,
                    color: e.done
                        ? AmaterasuColors.success
                        : AmaterasuColors.textMuted,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm),
                  Expanded(
                    child: Text(
                      e.quantity == null ? e.text : '${e.text} ×${e.quantity}',
                      style: TextStyle(
                        color: e.done
                            ? AmaterasuColors.textMuted
                            : AmaterasuColors.textPrimary,
                        decoration: e.done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
