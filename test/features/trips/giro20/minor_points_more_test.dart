// Giro 20, gruppo E (seconda parte, punti 66-74): i punti minori del
// collaudo dal vivo che si controllano senza aprire tutta la pagina.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_extras_lines.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_stop.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tabs.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_view.dart';

final _off = !(amaterasu210 && amaterasuPreview && amaterasuPuntiMinoriEnabled);

void main() => group('giro 20 E (66-74)', _tests, skip: _off);

void _tests() {
  test('66 S55: no Mappa view where the map has its own column', () {
    expect(tripItineraryTabsFor(360), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(390), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(1280), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(1500), isNot(contains(TripItineraryView.map)));
  });

  test('68 S65: the airport of the stop is written once', () {
    const dubai = 'Aeroporto Internazionale di Dubai';
    final l10n = lookupAppLocalizations(const Locale('it'));
    final item = TripTransport(
      id: 'f',
      tripId: 't',
      createdByUid: 'u',
      type: TripTransportType.flight,
      departureDate: DateTime(2027, 4, 10),
      extras: const TripTransportExtras(
        stops: [TripTransportStop(place: TripSectionPlace(name: dubai))],
      ),
    );
    final lines = tripTransportExtraLines(
      l10n,
      item,
      now: DateTime(2027),
      layover: const TripTransportLayover(150, dubai),
      nameOf: (u) => u,
    );
    final all = lines.map((l) => l.text).join(' | ');
    expect(dubai.allMatches(all).length, 1, reason: all);
  });
}
