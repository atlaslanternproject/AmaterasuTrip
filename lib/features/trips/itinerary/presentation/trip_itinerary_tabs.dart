// Schede dell'Itinerario come le tavole (blocco E): "Giorni | Linea |
// Mappa" in quest'ordine con nomi corti, e la riga sotto il titolo che
// cambia con la vista ("Giappone 2027 · 15 giorni", "Tutto il viaggio a
// colpo d'occhio", "Mappa · per giorno e per zona").

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_itinerary_view.dart';
import 'trip_itinerary_wide.dart';

/// Le viste nell'ordine mostrato.
List<TripItineraryView> get tripItineraryTabs => amaterasuItineraryV2Enabled
    ? const [
        TripItineraryView.day,
        TripItineraryView.timeline,
        TripItineraryView.map,
      ]
    : TripItineraryView.values;

/// Giro 20 (S55): where the map already sits in the right column, the
/// "Mappa" view would show it twice, so the selector leaves it out.
List<TripItineraryView> tripItineraryTabsFor(double width) =>
    amaterasuPuntiMinoriEnabled &&
        amaterasuItineraryV2Enabled &&
        width >= tripItineraryMapColumnMin
    ? [
        for (final v in tripItineraryTabs)
          if (v != TripItineraryView.map) v,
      ]
    : tripItineraryTabs;

/// The view to show: the day view when the chosen one is not offered.
TripItineraryView tripItineraryViewFor(double width, TripItineraryView v) =>
    tripItineraryTabsFor(width).contains(v) ? v : TripItineraryView.day;

String tripItineraryTabLabel(AppLocalizations l10n, TripItineraryView v) =>
    !amaterasuItineraryV2Enabled
    ? v.label(l10n)
    : switch (v) {
        TripItineraryView.day => l10n.itineraryTabDays,
        TripItineraryView.timeline => l10n.itineraryTabLine,
        TripItineraryView.map => l10n.itineraryTabMap,
      };

/// Riga sotto il titolo (null con l'interruttore spento).
Widget? tripItinerarySubtitle(
  AppLocalizations l10n,
  TripItineraryView view, {
  required String? tripName,
  required int days,
}) {
  if (!amaterasuItineraryV2Enabled) return null;
  // M25, P21: the same line in every view, on one line.
  final text = amaterasuPiccoliEnabled
      ? l10n.itinerarySubDays(tripName ?? '', days)
      : switch (view) {
          TripItineraryView.day => l10n.itinerarySubDays(tripName ?? '', days),
          TripItineraryView.timeline => l10n.itinerarySubLine,
          TripItineraryView.map => l10n.itinerarySubMap,
        };
  return Text(
    text,
    key: const Key('itinerary-subtitle'),
    maxLines: amaterasuPiccoliEnabled ? 1 : null,
    overflow: amaterasuPiccoliEnabled ? TextOverflow.ellipsis : null,
    style: const TextStyle(color: AmaterasuColors.textSecondary),
  );
}
