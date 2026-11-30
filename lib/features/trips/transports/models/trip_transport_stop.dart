// Scalo di un trasporto (1.75.0, schema approvato il 26/11/2026): luogo
// (nome obbligatorio, indirizzo e posizione Google facoltativi), arrivo e
// ripartenza (giorno e ora facoltativi) e fuso facoltativo. Al massimo 3,
// salvati nella lista "stops" dentro "extras" del trasporto.

import 'package:amaterasutrip/features/trips/sections/models/trip_section_fields.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_dates.dart';

class TripTransportStop {
  const TripTransportStop({
    this.place = const TripSectionPlace(),
    this.arrivalDate,
    this.arrivalTime,
    this.departureDate,
    this.departureTime,
    this.zone,
  });

  static const max = 3;

  /// Prefix of the place fields inside the stop map ("placeName", ...).
  static const placePrefix = 'place';

  final TripSectionPlace place;
  final DateTime? arrivalDate;
  final String? arrivalTime;
  final DateTime? departureDate;
  final String? departureTime;

  /// IANA time zone of the stop (e.g. Asia/Qatar).
  final String? zone;

  String? get name => place.name;

  /// The first known day of the stop (arrival, else departure).
  DateTime? get day => arrivalDate ?? departureDate;

  Map<String, dynamic> toMap() {
    String? clean(String? v) => TripSectionFields.clean(v);
    return {
      ...TripSectionPlace(
        name: _safe(place.name),
        address: _safe(place.address),
        placeId: _safe(place.placeId),
        latitude: place.latitude,
        longitude: place.longitude,
      ).toMap(placePrefix),
      if (arrivalDate != null)
        'arrivalDate': TripStayDates.format(arrivalDate!),
      'arrivalTime': ?clean(arrivalTime),
      if (departureDate != null)
        'departureDate': TripStayDates.format(departureDate!),
      'departureTime': ?clean(departureTime),
      'zone': ?clean(zone),
    };
  }

  /// The rules join the texts of a stop with "~": it becomes "-".
  static String? _safe(String? v) => v?.replaceAll('~', '-');

  static TripTransportStop fromMap(Map<String, dynamic> data) {
    String? text(String key) => TripSectionFields.readText(data, key);
    DateTime? day(String key) => TripStayDates.parse(data[key]);

    return TripTransportStop(
      place: TripSectionPlace.fromMap(data, placePrefix),
      arrivalDate: day('arrivalDate'),
      arrivalTime: text('arrivalTime'),
      departureDate: day('departureDate'),
      departureTime: text('departureTime'),
      zone: text('zone'),
    );
  }

  /// Stops of an "extras" map: only maps, at most [max].
  static List<TripTransportStop> listFrom(Object? raw) => [
    if (raw is List)
      for (final s in raw.take(max))
        if (s is Map) fromMap(Map<String, dynamic>.from(s)),
  ];

  static final _time = RegExp(r'^([01][0-9]|2[0-3]):[0-5][0-9]$');

  /// True when the stop breaks a firestore.rules limit.
  bool get invalid =>
      (name ?? '').trim().isEmpty ||
      place.invalid ||
      [
        arrivalTime,
        departureTime,
      ].any((t) => t != null && !_time.hasMatch(t)) ||
      (zone != null && !RegExp(r'^[A-Za-z0-9_+/-]{1,64}$').hasMatch(zone!));
}
