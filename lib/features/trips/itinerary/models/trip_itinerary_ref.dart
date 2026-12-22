// Elemento di una sezione che l'Itinerario può collegare (catalogo letto con
// la Mappa): sezione, identificativo, nome, luogo se c'è, stato attuale e
// le sue date (giorno, ora, ultimo giorno). Un trasporto ha le sue parti
// (partenza, scali, arrivo). Una voce collegata mostra sempre questi dati
// aggiornati: li legge, non li copia.

import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'trip_itinerary_item.dart';

/// One part of a transport: departure, a stop or the arrival.
class TripItineraryLeg {
  const TripItineraryLeg({
    required this.part,
    this.stopIndex,
    required this.placeName,
    this.place,
    this.day,
    this.time,
  });

  final TripItineraryPart part;
  final int? stopIndex;
  final String placeName;
  final TripItineraryPlace? place;
  final DateTime? day;
  final String? time;
}

class TripItineraryRef {
  const TripItineraryRef({
    required this.section,
    required this.refId,
    required this.title,
    this.zone,
    this.place,
    this.status,
    this.day,
    this.endDay,
    this.time,
    this.legs = const [],
    this.category,
  });

  /// Kind of the element (e.g. the transport type code), for its icon.
  final String? category;

  final TripSearchSection section;
  final String refId, title;
  final String? zone;
  final TripItineraryPlace? place;
  final TripBookingStatus? status;

  /// Dates of the element (e.g. check-in and check-out of a stay).
  final DateTime? day, endDay;
  final String? time;

  /// Parts of a transport, in order.
  final List<TripItineraryLeg> legs;

  /// The element has its own day: the itinerary takes it automatically.
  bool get dated => day != null || legs.any((l) => l.day != null);

  /// The same element with its position (zone kept), or without one.
  TripItineraryRef at(TripItineraryPlace? found) => TripItineraryRef(
    section: section,
    refId: refId,
    title: title,
    zone: zone,
    status: status,
    day: day,
    endDay: endDay,
    time: time,
    legs: legs,
    category: category,
    place: found == null
        ? (zone == null ? null : TripItineraryPlace(name: title, zone: zone))
        : TripItineraryPlace(
            name: found.name,
            latitude: found.latitude,
            longitude: found.longitude,
            zone: zone ?? found.zone,
          ),
  );

  /// Key of the element ("section/id"), as the itinerary links it.
  String get key => '${section.name}/$refId';

  /// The new items that link this element, on [fallbackDay] when it has no
  /// day of its own: one per part for a transport.
  List<TripItineraryItem> newItems({
    required String tripId,
    required String uid,
    required DateTime fallbackDay,
  }) => [
    if (legs.isEmpty)
      TripItineraryItem(
        tripId: tripId,
        createdByUid: uid,
        day: day ?? fallbackDay,
        kind: TripItineraryKind.ref,
        title: title,
        time: time,
        endDay: endDay,
        section: section,
        refId: refId,
        place: place,
        status: status,
      )
    else
      for (final l in legs)
        TripItineraryItem(
          tripId: tripId,
          createdByUid: uid,
          day: l.day ?? day ?? fallbackDay,
          kind: TripItineraryKind.ref,
          title: l.placeName,
          time: l.time,
          section: section,
          refId: refId,
          part: l.part,
          stopIndex: l.stopIndex,
          place: l.place,
          status: status,
        ),
  ];

  /// [item] with the live data of this element (name, place, status and,
  /// when the element has them, its dates).
  TripItineraryItem applyTo(TripItineraryItem item) {
    if (item.part != null) {
      final leg = legs
          .where((l) => l.part == item.part && l.stopIndex == item.stopIndex)
          .firstOrNull;
      if (leg == null) {
        return item.copyWith(status: () => status, category: () => category);
      }
      return item.copyWith(
        category: () => category,
        title: leg.placeName,
        place: () => leg.place ?? item.place,
        status: () => status,
        day: leg.day,
        time: leg.day == null ? null : () => leg.time,
      );
    }
    return item.copyWith(
      category: () => category,
      title: title,
      place: () => place ?? item.place,
      status: () => status,
      day: day,
      time: day == null ? null : () => time,
      endDay: day == null ? null : () => endDay,
    );
  }
}
