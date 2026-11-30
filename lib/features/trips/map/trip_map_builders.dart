// Costruzione dei punti della Mappa dagli elementi delle sezioni: un punto
// solo se c'è la posizione; gli elementi senza posizione (non compaiono
// sulla mappa) restano in un elenco a parte.

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'trip_map_kind.dart';
import 'trip_map_point.dart';

/// Collects points, counts the elements without a position and keeps the
/// catalog of every element (with the first position, if any).
class TripMapPoints {
  final points = <TripMapPoint>[];
  final catalog = <TripItineraryRef>[];
  final missing = <TripItineraryRef>[];

  /// Adds the element: its points with a position, and [ref] to the
  /// catalog.
  void add(List<TripMapPoint?> places, TripItineraryRef ref) {
    final found = places.whereType<TripMapPoint>().toList();
    final known = ref.at(found.firstOrNull?.place);
    found.isEmpty ? missing.add(known) : points.addAll(found);
    catalog.add(known);
  }
}

TripMapPoint? tripMapPointAt(
  String id,
  TripSearchSection section,
  String refId,
  String title,
  double? lat,
  double? lng, {
  String? placeName,
  String? zone,
  DateTime? day,
  String? time,
  TripBookingStatus? status,
  String? person,
  String? placeId,
  String? category,
}) => lat == null || lng == null
    ? null
    : TripMapPoint(
        id: id,
        title: title,
        place: TripItineraryPlace(
          name: placeName ?? title,
          latitude: lat,
          longitude: lng,
          zone: zone,
        ),
        section: section,
        refId: refId,
        day: day,
        time: time,
        status: status,
        personUid: person,
        placeId: placeId,
        givenKind: tripMapKindOf(section, category: category, name: title),
      );

TripMapPoint? tripMapPointOf(
  String id,
  TripSearchSection s,
  String refId,
  String title,
  TripSectionPlace p, {
  String? zone,
  DateTime? day,
  String? time,
  TripBookingStatus? status,
  String? person,
  String? category,
}) => tripMapPointAt(
  id,
  s,
  refId,
  title,
  p.latitude,
  p.longitude,
  placeName: p.name,
  zone: zone,
  day: day,
  time: time,
  status: status,
  person: person,
  placeId: p.placeId,
  category: category,
);

/// A section place as an itinerary place (null without a name).
TripItineraryPlace? tripItineraryPlaceOf(TripSectionPlace p, String? zone) =>
    p.name == null
    ? null
    : TripItineraryPlace(
        name: p.name!,
        latitude: p.latitude,
        longitude: p.longitude,
        zone: zone,
      );
