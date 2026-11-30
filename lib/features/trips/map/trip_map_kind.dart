// Tipo di luogo di un pin (1.82.0): icona diversa per alloggio, mezzo di
// trasporto, biglietto, ristorante, tempio, museo, parco, shopping...
// Ricavato solo dai dati dell'app (sezione, categoria e parole del nome),
// nessuna richiesta a Google. Lo usano i pin e la Legenda.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

enum TripMapKind {
  stay(Icons.hotel_rounded),
  flight(Icons.flight_rounded),
  train(Icons.train_rounded),
  bus(Icons.directions_bus_rounded),
  ferry(Icons.directions_boat_rounded),
  car(Icons.directions_car_rounded),
  transport(Icons.commute_rounded),
  ticket(Icons.confirmation_number_rounded),
  tour(Icons.tour_rounded),
  restaurant(Icons.restaurant_rounded),
  temple(Icons.temple_buddhist_rounded),
  museum(Icons.museum_rounded),
  park(Icons.park_rounded),
  sight(Icons.account_balance_rounded),
  shopping(Icons.shopping_bag_rounded),
  nightlife(Icons.nightlife_rounded),
  city(Icons.location_city_rounded),
  experience(Icons.auto_awesome_rounded),
  place(Icons.place_rounded),
  free(Icons.edit_note_rounded);

  const TripMapKind(this.icon);

  final IconData icon;

  String label(AppLocalizations l10n) => switch (this) {
    stay => l10n.mapKindStay,
    flight => l10n.mapKindFlight,
    train => l10n.mapKindTrain,
    bus => l10n.mapKindBus,
    ferry => l10n.mapKindFerry,
    car => l10n.mapKindCar,
    transport => l10n.mapKindTransport,
    ticket => l10n.mapKindTicket,
    tour => l10n.mapKindTour,
    restaurant => l10n.mapKindRestaurant,
    temple => l10n.mapKindTemple,
    museum => l10n.mapKindMuseum,
    park => l10n.mapKindPark,
    sight => l10n.mapKindSight,
    shopping => l10n.mapKindShopping,
    nightlife => l10n.mapKindNightlife,
    city => l10n.mapKindCity,
    experience => l10n.mapKindExperience,
    place => l10n.mapKindPlace,
    free => l10n.mapKindFree,
  };
}

final _temple = RegExp(
  r'(templ|tempio|santuario|shrine|jinja|-ji\b|\bji\b|pagod|church|chiesa|duomo|cattedral|cathedral|basilic|mosque|moschea)',
  caseSensitive: false,
);
final _museum = RegExp(
  r'(muse|gallery|galleria|pinacotec)',
  caseSensitive: false,
);
final _park = RegExp(
  r'(park|parco|garden|giardin|bosco|forest|foresta|lago|lake|beach|spiaggia)',
  caseSensitive: false,
);

/// The kind from the name, when it says temple, museum or park.
TripMapKind? _fromName(String name) => _temple.hasMatch(name)
    ? TripMapKind.temple
    : _museum.hasMatch(name)
    ? TripMapKind.museum
    : _park.hasMatch(name)
    ? TripMapKind.park
    : null;

/// Kind of a pin from its section, its category code and its name.
TripMapKind tripMapKindOf(
  TripSearchSection? section, {
  String? category,
  String name = '',
}) => switch (section) {
  null => TripMapKind.free,
  TripSearchSection.stays => TripMapKind.stay,
  TripSearchSection.restaurants => TripMapKind.restaurant,
  TripSearchSection.transports => switch (category) {
    'flight' => TripMapKind.flight,
    'train' => TripMapKind.train,
    'bus' => TripMapKind.bus,
    'ferry' => TripMapKind.ferry,
    'carRental' || 'transfer' => TripMapKind.car,
    _ => TripMapKind.transport,
  },
  TripSearchSection.reservations => switch (category) {
    'tour' || 'excursion' => TripMapKind.tour,
    _ => _fromName(name) ?? TripMapKind.ticket,
  },
  TripSearchSection.savedPlaces => switch (category) {
    'food' => TripMapKind.restaurant,
    'shopping' => TripMapKind.shopping,
    'nightlife' => TripMapKind.nightlife,
    'nature' => _fromName(name) ?? TripMapKind.park,
    'sight' => _fromName(name) ?? TripMapKind.sight,
    _ => _fromName(name) ?? TripMapKind.place,
  },
  TripSearchSection.bucketList => switch (category) {
    'city' || 'area' => TripMapKind.city,
    'experience' || 'event' => TripMapKind.experience,
    _ => _fromName(name) ?? TripMapKind.sight,
  },
  _ => _fromName(name) ?? TripMapKind.place,
};
