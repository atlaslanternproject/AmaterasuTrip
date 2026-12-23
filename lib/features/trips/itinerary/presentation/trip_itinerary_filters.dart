// Filtri di Itinerario e Mappa con il pannello condiviso dei filtri
// (showAmaterasuFilterSheet): sezione (o voce libera), persona, stato e,
// nella Mappa, giorno e "In itinerario" (gli elementi già inseriti diventano
// trasparenti, come i luoghi fuori dal giorno). Un valore nullo vuol dire
// "tutti".

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import '../models/trip_itinerary_item.dart';
import '../models/trip_itinerary_logic.dart';

class TripItineraryFilters {
  const TripItineraryFilters({
    this.section,
    this.person,
    this.status,
    this.day,
    this.inItinerary,
  });

  /// A TripSearchSection name, or "free" for free items and free days.
  final String? section;
  final String? person;
  final TripBookingStatus? status;
  final DateTime? day;

  /// Map only: true dims the elements already in the itinerary.
  final bool? inItinerary;

  int get count => [
    section,
    person,
    status,
    day,
    inItinerary,
  ].where((v) => v != null).length;

  bool matches(TripItineraryItem i) =>
      (section == null || (i.section?.name ?? 'free') == section) &&
      (person == null || i.personUid == person) &&
      (status == null || i.status == status) &&
      (day == null ||
          TripItineraryLogic.dateOnly(i.day) ==
              TripItineraryLogic.dateOnly(day!));

  /// Map points: section, person and status as above; with a day, the
  /// points of other days go away and those without a day stay (dimmed).
  bool matchesPoint(TripMapPoint p) =>
      (section == null || (p.section?.name ?? 'free') == section) &&
      (person == null || p.personUid == person) &&
      (status == null || p.status == status) &&
      (day == null ||
          p.day == null ||
          TripItineraryLogic.dateOnly(p.day!) ==
              TripItineraryLogic.dateOnly(day!));

  TripItineraryFilters copy({
    String? Function()? section,
    String? Function()? person,
    TripBookingStatus? Function()? status,
    DateTime? Function()? day,
    bool? Function()? inItinerary,
  }) => TripItineraryFilters(
    section: section == null ? this.section : section(),
    person: person == null ? this.person : person(),
    status: status == null ? this.status : status(),
    day: day == null ? this.day : day(),
    inItinerary: inItinerary == null ? this.inItinerary : inItinerary(),
  );
}

Future<void> showTripItineraryFilters(
  BuildContext context, {
  required ValueListenable<TripItineraryFilters> filters,
  required Map<String, String> names,
  required ValueChanged<TripItineraryFilters> onChanged,
  List<DateTime> days = const [],
  bool inItineraryFilter = false,
}) {
  final l10n = AppLocalizations.of(context)!;
  AmaterasuFilterGroup group<T>(
    String id,
    String title,
    T? selected,
    List<(T?, String)> options,
    TripItineraryFilters Function(T?) apply,
    ValueChanged<TripItineraryFilters> update,
  ) => AmaterasuFilterGroup(title, [
    for (final (value, label) in options)
      AmaterasuFilterOption(
        key:
            'itinerary-filter-$id-${value is DateTime ? value.day : value ?? 'all'}',
        label: label,
        selected: selected == value,
        onTap: () => update(apply(value)),
      ),
  ]);
  return showAmaterasuFilterSheet<TripItineraryFilters>(
    context,
    keyPrefix: 'itinerary',
    initial: filters.value,
    listenable: filters,
    onChanged: onChanged,
    isActive: (f) => f.count > 0,
    cleared: (_) => const TripItineraryFilters(),
    groupsOf: (f, update) => [
      group<String>(
        'section',
        l10n.itineraryFilterSection,
        f.section,
        [
          (null, l10n.itineraryAll),
          for (final s in [
            TripSearchSection.stays,
            TripSearchSection.transports,
            TripSearchSection.reservations,
            TripSearchSection.restaurants,
            TripSearchSection.savedPlaces,
            TripSearchSection.bucketList,
          ])
            (s.name, s.label(l10n)),
          ('free', l10n.itineraryFreeItem),
        ],
        (v) => f.copy(section: () => v),
        update,
      ),
      group<String>(
        'person',
        l10n.itineraryFilterPerson,
        f.person,
        [
          (null, l10n.itineraryAll),
          for (final e in names.entries) (e.key, e.value),
        ],
        (v) => f.copy(person: () => v),
        update,
      ),
      group<TripBookingStatus>(
        'status',
        l10n.itineraryFilterStatus,
        f.status,
        [
          (null, l10n.itineraryAll),
          for (final s in [TripBookingStatus.booked, TripBookingStatus.toBook])
            (s, TripSectionLabels.status(s, l10n)),
        ],
        (v) => f.copy(status: () => v),
        update,
      ),
      if (days.isNotEmpty)
        group<DateTime>(
          'day',
          l10n.itineraryFilterDay,
          f.day,
          [
            (null, l10n.itineraryAll),
            for (final d in days)
              (
                d,
                amaterasuGiorniDataEnabled
                    ? AmaterasuDates.dayPill(context, d)
                    : AmaterasuDates.day(context, d),
              ),
          ],
          (v) => f.copy(day: () => v),
          update,
        ),
      // Map page only.
      if (inItineraryFilter)
        group<bool>(
          'in-itinerary',
          l10n.mapFilterInItinerary,
          f.inItinerary,
          [(null, l10n.itineraryAll), (true, l10n.mapFilterInItineraryDim)],
          (v) => f.copy(inItinerary: () => v),
          update,
        ),
    ],
  );
}
