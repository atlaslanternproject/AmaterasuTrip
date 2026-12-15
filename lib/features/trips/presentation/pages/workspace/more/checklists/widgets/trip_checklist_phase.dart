// Checklist "Prima / Dopo" (blocco D, tavola Checklist, decisione 14): il
// selettore al posto di Card / Elenco e le liste della fase scelta (Dopo =
// modelli Dopo il viaggio e Valigia del ritorno).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist_templates.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

List<TripChecklist> tripChecklistsOfPhase(
  List<TripChecklist> lists,
  bool after,
) => [
  for (final l in lists)
    if (TripChecklistTemplates.isAfter(l) == after) l,
];

class TripChecklistPhaseSwitch extends StatelessWidget {
  const TripChecklistPhaseSwitch({
    super.key,
    required this.after,
    required this.onChanged,
  });

  final bool after;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionSegments<bool>(
      keyPrefix: 'checklist-phase',
      values: const [false, true],
      codeOf: (v) => v ? 'after' : 'before',
      labelOf: (v) => v ? l10n.checklistPhaseAfter : l10n.checklistPhaseBefore,
      iconOf: (v) =>
          v ? Icons.flight_land_rounded : Icons.flight_takeoff_rounded,
      selected: after,
      onChanged: onChanged,
    );
  }
}
