// Note nelle viste: icona (fissata, privata o normale), titolo, etichette
// Privata/Condivisa e Fissata, testo formattato, elemento collegato,
// avanzamento della checklist; nella card grande le voci della checklist
// si spuntano direttamente. Qui anche nomi e icone delle sezioni collegabili.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

abstract final class TripNoteLabels {
  static String section(String code, AppLocalizations l10n) => switch (code) {
    'stays' =>
      amaterasuPiccoli210Enabled ? l10n.tripStaysShort : l10n.tripHotelsTitle,
    'transports' => l10n.tripTransportTitle,
    'reservations' => l10n.tripBookingsTitle,
    'restaurants' => l10n.tripRestaurantsTitle,
    _ => l10n.tripSavedPlacesTitle,
  };

  static IconData sectionIcon(String code) => switch (code) {
    'stays' =>
      (amaterasuRoundedIconsEnabled
          ? Icons.hotel_rounded
          : Icons.hotel_outlined),
    'transports' => Icons.flight_takeoff_rounded,
    'reservations' =>
      (amaterasuRoundedIconsEnabled
          ? Icons.confirmation_number_rounded
          : Icons.confirmation_number_outlined),
    'restaurants' =>
      (amaterasuRoundedIconsEnabled
          ? Icons.restaurant_rounded
          : Icons.restaurant_outlined),
    _ => Icons.bookmark_outline_rounded,
  };
}

TripSectionEntry tripNoteEntry(BuildContext context, TripNote note) {
  final l10n = AppLocalizations.of(context)!;
  final total = note.checklist.length;
  return TripSectionEntry(
    id: note.id,
    icon: note.pinned
        ? Icons.push_pin_rounded
        : (note.isPrivate
              ? Icons.lock_outline_rounded
              : (amaterasuRoundedIconsEnabled
                    ? Icons.sticky_note_2_rounded
                    : Icons.sticky_note_2_outlined)),
    title: note.title,
    highlight: total == 0
        ? null
        : l10n.noteChecklistProgress(note.doneCount, total),
    chips: [
      TripSectionChip(
        label: note.isPrivate ? l10n.notePrivate : l10n.noteShared,
        color: note.isPrivate
            ? AmaterasuColors.accentGold
            : AmaterasuColors.textSecondary,
        icon: note.isPrivate
            ? Icons.lock_outline_rounded
            : (amaterasuRoundedIconsEnabled
                  ? Icons.group_rounded
                  : Icons.group_outlined),
      ),
      if (note.pinned)
        TripSectionChip(
          label: l10n.notePinned,
          color: AmaterasuColors.accentBudget,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.push_pin_rounded
              : Icons.push_pin_outlined),
        ),
      for (final label in note.customCategories)
        TripSectionChip(
          label: label,
          color: AmaterasuColors.textSecondary,
          icon: Icons.label_outline_rounded,
        ),
    ],
    lines: [
      if (note.link case final link?)
        TripSectionLine(
          TripNoteLabels.sectionIcon(link.section),
          l10n.noteLinkedTo(
            amaterasuShownName(link.name),
            TripNoteLabels.section(link.section, l10n),
          ),
          key: Key('note-linked-${note.id}'),
        ),
      if (note.body case final body?)
        TripSectionLine(
          (amaterasuRoundedIconsEnabled
              ? Icons.notes_rounded
              : Icons.notes_outlined),
          body,
          formatted: true,
        ),
    ],
    links: TripSectionLabels.usefulLinks(note.usefulLinks, l10n),
  );
}

/// Checklist of a note with tappable boxes (big card only).
class TripNoteChecklist extends ConsumerWidget {
  const TripNoteChecklist({
    super.key,
    required this.note,
    required this.onToggle,
  });

  final TripNote note;
  final void Function(int index) onToggle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (note.checklist.isEmpty) return const SizedBox.shrink();
    // Giro 20 (punto 52): Solo lettura sees the boxes, does not tick them.
    final can =
        !amaterasuDatiTestiEnabled ||
        ref.watch(tripCanProvider((note.tripId, TripAction.addEdit)));
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      // Transparent Material so the tiles paint their ink inside the card.
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            for (final (index, item) in note.checklist.indexed)
              CheckboxListTile(
                key: Key('note-check-${note.id}-$index'),
                dense: true,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AmaterasuColors.accentBudget,
                value: item.done,
                onChanged: can ? (_) => onToggle(index) : null,
                title: Text(
                  item.text,
                  style: TextStyle(
                    color: item.done
                        ? AmaterasuColors.textMuted
                        : AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.body,
                    decoration: item.done ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
