// Tutte le voci di una checklist nella sua scheda (pannello info sul
// computer, giro 2 del 16/12): in ordine, con la spunta e la quantità.
// Giro 20 (punto 22): chi può modificare spunta qui, come nella lista.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/checklists/providers/trip_checklists_provider.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';

class TripChecklistSheetEntries extends ConsumerWidget {
  const TripChecklistSheetEntries({super.key, required this.list});

  final TripChecklist list;

  Future<void> _toggle(
    BuildContext context,
    WidgetRef ref,
    TripChecklistEntry e,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(tripChecklistEntriesProvider).setDone(list, e.id, !e.done);
    } catch (_) {
      showAmaterasuMessageOn(messenger, l10n.sectionsSaveError);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final can =
        amaterasuPulsantiVeriEnabled &&
        ref.watch(tripCanProvider((list.tripId, TripAction.addEdit)));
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
                  if (can)
                    SizedBox.square(
                      dimension: AmaterasuSpacing.lg,
                      child: Checkbox(
                        key: Key('checklist-sheet-check-${e.id}'),
                        value: e.done,
                        activeColor: AmaterasuColors.accentBudget,
                        onChanged: (_) => _toggle(context, ref, e),
                      ),
                    )
                  else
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
