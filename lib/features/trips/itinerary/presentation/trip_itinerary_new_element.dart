// "Nuovo" dal "+" dell'Itinerario (decisione 13): apre l'editor vero della
// sezione, identico a quello della sua pagina (alloggi, trasporti,
// prenotazioni, ristoranti, luoghi salvati), e restituisce l'identificativo
// dell'elemento salvato; poi l'Itinerario crea la voce che lo richiama. La
// bucket list ha l'editor dentro la sua pagina: "Nuovo" apre la pagina con
// il suo editor, che poi aggiunge l'attività e torna qui (1.106.0).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_gaps.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/bookings/editor/trip_reservation_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_editor_dialog.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/restaurants/editor/trip_restaurant_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/saved_places/editor/trip_saved_place_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/editor/trip_transport_editor.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/editor/trip_shopping_editors.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';

/// Sections whose editor opens from the itinerary without changing it.
const tripItineraryNewSections = {
  TripSearchSection.stays,
  TripSearchSection.transports,
  TripSearchSection.reservations,
  TripSearchSection.restaurants,
  TripSearchSection.savedPlaces,
  TripSearchSection.bucketList,
  TripSearchSection.shopping,
};

/// Opens the editor of [section]; the id of the saved element, or null.
Future<String?> createTripSectionElement(
  BuildContext context,
  WidgetRef ref, {
  required String tripId,
  required String uid,
  required TripSearchSection section,
}) async {
  String? id;
  final names = ref.read(tripStaysMemberNamesProvider(tripId));
  final places = ref.read(amaterasuPlaceSearchProvider);
  final placeInfo = ref.read(amaterasuPlaceInfoProvider);
  final currency =
      amaterasuDefaultEntryCurrency(context) ??
      ref.read(tripStaysTripInfoProvider(tripId))?.currency ??
      'EUR';
  Future<bool> open(Widget editor) => showTripSectionEditor(context, editor);
  final saved = switch (section) {
    TripSearchSection.stays => await showTripStayEditor(
      context,
      tripId: tripId,
      authorUid: uid,
      memberNames: names,
      places: places,
      placeInfo: placeInfo,
      defaultCurrency: currency,
      suggested: switch (ref.read(tripStaysTripInfoProvider(tripId))) {
        final t? when amaterasuNuovoAlloggioEnabled => TripStaysGaps.firstGap(
          ref.read(tripStaysProvider(tripId)).value ?? const [],
          t.start,
          t.end,
        ),
        _ => null,
      },
      onSave: (s) async =>
          id = await ref.read(tripStaysRepositoryProvider).create(s),
    ),
    TripSearchSection.transports => await open(
      TripTransportEditor(
        tripId: tripId,
        authorUid: uid,
        memberNames: names,
        places: places,
        defaultCurrency: currency,
        onSave: (t) async =>
            id = await ref.read(tripTransportsStoreProvider).create(t),
      ),
    ),
    TripSearchSection.reservations => await open(
      TripReservationEditor(
        tripId: tripId,
        authorUid: uid,
        memberNames: names,
        places: places,
        defaultCurrency: currency,
        onSave: (r) async =>
            id = await ref.read(tripReservationsStoreProvider).create(r),
      ),
    ),
    TripSearchSection.restaurants => await open(
      TripRestaurantEditor(
        tripId: tripId,
        authorUid: uid,
        places: places,
        placeInfo: placeInfo,
        defaultCurrency: currency,
        onSave: (r) async =>
            id = await ref.read(tripRestaurantsStoreProvider).create(r),
      ),
    ),
    TripSearchSection.savedPlaces => await open(
      TripSavedPlaceEditor(
        tripId: tripId,
        authorUid: uid,
        places: places,
        placeInfo: placeInfo,
        currency: currency,
        onSave: (p) async =>
            id = await ref.read(tripSavedPlacesStoreProvider).create(p),
      ),
    ),
    TripSearchSection.shopping => await open(
      TripShoppingEditor(
        tripId: tripId,
        authorUid: uid,
        memberNames: names,
        defaultCurrency: currency,
        onSave: (s) async =>
            id = await ref.read(tripShoppingStoreProvider).create(s),
      ),
    ),
    TripSearchSection.bucketList => () {
      GoRouter.of(context).go('/trips/$tripId/bucket-list?new=itinerary');
      return false;
    }(),
    _ => false,
  };
  return saved ? id : null;
}
