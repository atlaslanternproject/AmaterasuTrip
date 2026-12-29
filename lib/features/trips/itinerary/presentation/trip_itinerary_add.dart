// "Aggiungi voce" dell'Itinerario (decisione 13): prima si sceglie cosa
// aggiungere (voce libera, giornata libera o una sezione); per una sezione
// si cerca tra i suoi elementi ("Nuovo" arriva al passo 3d). Se l'elemento
// ha già le sue date le voci nascono subito (un trasporto: una per parte),
// altrimenti lo stesso editor con giorno e ora facoltativa. Autore: chi
// aggiunge.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_choice_tile.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../data/trip_itinerary_codec.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_ref.dart';
import 'trip_itinerary_add_search.dart';
import 'trip_itinerary_editor.dart';
import 'trip_itinerary_new_element.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Singular name of a section in the "+" choice.
String tripItinerarySectionName(AppLocalizations l10n, TripSearchSection s) =>
    switch (s) {
      TripSearchSection.stays => l10n.itineraryKindStay,
      TripSearchSection.transports => l10n.itineraryKindTransport,
      TripSearchSection.reservations => l10n.itineraryKindReservation,
      TripSearchSection.restaurants => l10n.itineraryKindRestaurant,
      TripSearchSection.savedPlaces => l10n.itineraryKindSavedPlace,
      TripSearchSection.shopping => l10n.itineraryKindShopping,
      _ => l10n.itineraryKindBucket,
    };

/// The new items (several for a transport, one per part), or null.
Future<List<TripItineraryItem>?> addTripItineraryItem(
  BuildContext context, {
  required DateTime day,
  required List<DateTime> days,
  required String tripId,
  required String uid,
  required List<TripItineraryRef> catalog,
  required Set<String> linked,
  Future<TripItineraryRef?> Function(TripSearchSection section)? createNew,
}) async {
  final l10n = AppLocalizations.of(context)!;
  TripItineraryItem free(TripItineraryKind kind) => TripItineraryItem(
    tripId: tripId,
    createdByUid: uid,
    day: day,
    kind: kind,
    title: kind == TripItineraryKind.freeDay ? l10n.itineraryFreeDay : '',
  );
  Widget choice(String key, IconData icon, String label, Object value) =>
      Builder(
        // Giro 20 (D21): the same choices as "Al volo".
        builder: (sheet) => amaterasuPuntiMinoriEnabled
            ? AmaterasuChoiceTile(
                key: Key('itinerary-add-$key'),
                icon: icon,
                title: label,
                onTap: () => Navigator.pop(sheet, value),
              )
            : Padding(
                padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
                child: AmaterasuButton.secondary(
                  key: Key('itinerary-add-$key'),
                  icon: icon,
                  label: label,
                  onPressed: () => Navigator.pop(sheet, value),
                ),
              ),
      );
  final picked = await showAmaterasuSheet<Object>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.itineraryAdd,
              style: TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: amaterasuPuntiMinoriEnabled
                    ? AmaterasuTextSize.title
                    : AmaterasuTextSize.legacy18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            choice(
              'free',
              Icons.edit_note_rounded,
              l10n.itineraryAddFree,
              TripItineraryKind.free,
            ),
            choice(
              'free-day',
              (amaterasuRoundedIconsEnabled
                  ? Icons.wb_sunny_rounded
                  : Icons.wb_sunny_outlined),
              l10n.itineraryAddFreeDay,
              TripItineraryKind.freeDay,
            ),
            Padding(
              padding: const EdgeInsets.only(
                top: AmaterasuSpacing.sm,
                bottom: AmaterasuSpacing.sm,
              ),
              child: Text(
                l10n.itineraryAddExisting,
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            ),
            for (final s in tripItineraryRefSections)
              // Giro 20 (D23): Shopping is not added to the itinerary
              // (items already saved stay).
              if (!amaterasuPuntiMinoriEnabled ||
                  s != TripSearchSection.shopping)
                choice(
                  'section-${s.name}',
                  s.icon,
                  tripItinerarySectionName(l10n, s),
                  s,
                ),
            // Giro 20 (D22): "Chiudi" like "Al volo".
            if (amaterasuPuntiMinoriEnabled)
              Builder(
                builder: (sheet) => Padding(
                  padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
                  child: AmaterasuButton.tertiary(
                    key: const Key('itinerary-add-close'),
                    label: l10n.tripQuickClose,
                    onPressed: () => Navigator.pop(sheet),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
  if (picked == null || !context.mounted) return null;
  final TripItineraryItem start;
  if (picked is TripItineraryKind) {
    start = free(picked);
  } else {
    final section = picked as TripSearchSection;
    final found = await searchTripItineraryRef(
      context,
      section: section,
      catalog: catalog,
      linked: linked,
      canCreate:
          createNew != null && tripItineraryNewSections.contains(section),
    );
    if (found == null || !context.mounted) return null;
    // "Nuovo": the real editor of the section, then the item.
    final ref = found.createNew ? await createNew!(section) : found.ref;
    if (ref == null) return null;
    final items = ref.newItems(tripId: tripId, uid: uid, fallbackDay: day);
    // Dates of the element: taken automatically, nothing to ask.
    if (ref.dated) return items;
    start = items.single;
  }
  if (!context.mounted) return null;
  final edited = await editTripItineraryItem(
    context,
    item: start,
    days: days,
    isNew: picked is TripItineraryKind,
  );
  return edited == null ? null : [edited];
}
