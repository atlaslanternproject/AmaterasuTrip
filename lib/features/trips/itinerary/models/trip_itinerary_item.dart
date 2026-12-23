// Voce dell'Itinerario (docs/design/MAPPA-ITINERARIO.md), salvata in
// trips/{tripId}/itinerary: riferimento a un elemento di una sezione, voce
// libera o giornata libera; giorno, ora e ora di fine facoltative, ordine a
// mano, luogo con zona, "fatto invece" (testo o elemento). L'autore è chi
// l'ha aggiunta (filtro persona). Le voci collegate leggono giorno, ora e
// ultimo giorno dall'elemento; un trasporto ha una voce per parte.

import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_item.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

enum TripItineraryKind { ref, free, freeDay }

/// Part of a transport (departure, stops, arrival) or of a stay (check-in,
/// check-out, 1.105.0): one item each, linked to the same element.
enum TripItineraryPart { departure, stop, arrival, checkIn, checkOut }

/// One name per neighbourhood: "Taito City", "Taito-ku" and "Taito" are
/// the same zone (Google adds "City", "Ward" or "-ku").
String? tripItineraryZoneName(String? zone) {
  var z = zone?.trim();
  if (z == null || z.isEmpty) return null;
  z = z.replaceFirst(
    RegExp(r'([ -](city|ward|ku|shi)|[区市])$', caseSensitive: false),
    '',
  );
  return z.trim().isEmpty ? zone!.trim() : z.trim();
}

/// A position on the map with its zone (area or city).
class TripItineraryPlace {
  const TripItineraryPlace({
    required this.name,
    this.latitude,
    this.longitude,
    this.zone,
  });

  final String name;
  final double? latitude, longitude;

  /// Null: "Senza zona".
  final String? zone;

  bool get hasPosition => latitude != null && longitude != null;
}

class TripItineraryItem implements TripSectionItem {
  const TripItineraryItem({
    this.id = '',
    this.tripId = '',
    this.createdByUid = '',
    required this.day,
    required this.kind,
    required this.title,
    this.time,
    this.endTime,
    this.order = 0,
    this.section,
    this.refId,
    this.place,
    this.note,
    this.status,
    this.actual,
    this.actualSection,
    this.actualRefId,
    this.endDay,
    this.part,
    this.stopIndex,
    this.category,
  });

  /// Kind of the referenced element (e.g. "flight"), read like [status].
  final String? category;

  @override
  final String id;
  @override
  final String tripId;

  /// Who added the item (person filter).
  @override
  final String createdByUid;

  /// Calendar day (time ignored).
  final DateTime day;
  final TripItineraryKind kind;
  final String title;

  /// "HH:MM" or null; [endTime] optional end of the item.
  final String? time, endTime;
  final int order;

  /// Section of a reference (same codes and icons as Cerca).
  final TripSearchSection? section;
  final String? refId;
  final TripItineraryPlace? place;
  final String? note;

  /// Status of the referenced element (read from its section, not saved).
  final TripBookingStatus? status;

  /// "Fatto invece": free text and/or an element of a section.
  final String? actual;
  final TripSearchSection? actualSection;
  final String? actualRefId;

  /// Last day of an item over more days (e.g. the check-out of a stay).
  final DateTime? endDay;

  /// Transport part and, for a stop, its index (0..2).
  final TripItineraryPart? part;
  final int? stopIndex;

  /// Key of the linked element part: "section/id" or "section/id/part/n".
  String get refKey => [
    section?.name,
    refId,
    if (part != null) part!.name,
    if (stopIndex != null) stopIndex,
  ].join('/');

  @override
  String? get expenseId => null;

  @override
  String get displayName => title;

  /// The zone label, one name per neighbourhood.
  String? get zone => tripItineraryZoneName(place?.zone);

  /// Who added the item (person filter).
  String get personUid => createdByUid;

  TripItineraryItem copyWith({
    String? id,
    DateTime? day,
    String? Function()? time,
    String? Function()? endTime,
    int? order,
    String? title,
    String? Function()? note,
    String? Function()? actual,
    TripItineraryPlace? Function()? place,
    TripBookingStatus? Function()? status,
    DateTime? Function()? endDay,
    (TripSearchSection?, String?) Function()? actualRef,
    String? Function()? category,
  }) => TripItineraryItem(
    id: id ?? this.id,
    tripId: tripId,
    createdByUid: createdByUid,
    day: day ?? this.day,
    kind: kind,
    title: title ?? this.title,
    time: time == null ? this.time : time(),
    endTime: endTime == null ? this.endTime : endTime(),
    order: order ?? this.order,
    section: section,
    refId: refId,
    place: place == null ? this.place : place(),
    note: note == null ? this.note : note(),
    status: status == null ? this.status : status(),
    actual: actual == null ? this.actual : actual(),
    actualSection: actualRef == null ? actualSection : actualRef().$1,
    actualRefId: actualRef == null ? actualRefId : actualRef().$2,
    endDay: endDay == null ? this.endDay : endDay(),
    part: part,
    stopIndex: stopIndex,
    category: category == null ? this.category : category(),
  );
}
