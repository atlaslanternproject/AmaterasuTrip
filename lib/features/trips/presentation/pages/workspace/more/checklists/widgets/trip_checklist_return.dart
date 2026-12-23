// "Valigia del ritorno" (blocco D, tavola ChecklistDopo, decisione 14):
// accanto a ogni voce la quantità della Valigia ("Prima ×2") e "Ne manca 1"
// se al ritorno sono meno; in cima Hikari spiega, in fondo "Comprati in
// viaggio · da Shopping" (solo lettura). Le voci hanno gli stessi id della
// Valigia da cui sono state copiate.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist_templates.dart';
import 'package:amaterasutrip/features/trips/checklists/providers/trip_checklists_provider.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

bool tripChecklistIsReturn(TripChecklist list) =>
    list.template == 'returnPacking';

/// Quante ne mancano al ritorno (0 se nessuna).
int tripChecklistMissing(TripChecklistEntry? before, TripChecklistEntry now) {
  if (before == null) return 0;
  final missing = (before.quantity ?? 1) - (now.quantity ?? 1);
  return missing > 0 ? missing : 0;
}

/// Hikari che spiega la colonna Prima (in cima alla lista).
class TripChecklistReturnHint extends StatelessWidget {
  const TripChecklistReturnHint({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
    child: AmaterasuHikariNote(
      text: AppLocalizations.of(context)!.checklistReturnHint,
    ),
  );
}

/// "Prima ×N" e "Ne manca" accanto a una voce.
class TripChecklistBeforeCount extends ConsumerWidget {
  const TripChecklistBeforeCount({
    super.key,
    required this.tripId,
    required this.entry,
  });

  final String tripId;
  final TripChecklistEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final lists = ref.watch(tripChecklistsProvider(tripId)).asData?.value;
    final packing = TripChecklistTemplates.packingOf(lists ?? const []);
    final before = packing?.entries[entry.id];
    final missing = tripChecklistMissing(before, entry);
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return Column(
      key: Key('checklist-before-${entry.id}'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${l10n.checklistBeforeColumn} '
          '${before == null ? '—' : '×${before.quantity ?? 1}'}',
          style: small,
        ),
        if (missing > 0)
          Text(
            l10n.checklistMissing(missing),
            style: small.copyWith(color: AmaterasuColors.accentGold),
          ),
      ],
    );
  }
}

/// "Comprati in viaggio · da Shopping": quello che è stato comprato.
class TripChecklistBoughtSection extends ConsumerWidget {
  const TripChecklistBoughtSection({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(tripShoppingProvider(tripId)).asData?.value;
    final bought = [
      for (final i in items ?? const [])
        if (i.bought) i.name,
    ];
    if (bought.isEmpty) return const SizedBox.shrink();
    return Padding(
      key: const Key('checklist-bought'),
      padding: const EdgeInsets.only(top: AmaterasuSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.checklistBoughtTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.section,
              fontWeight: FontWeight.w700,
            ),
          ),
          for (final name in bought)
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AmaterasuSpacing.xs,
              ),
              child: Text(
                name,
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
            ),
        ],
      ),
    );
  }
}
