// Dopo "Controlla e salva" di Incolla una conferma (blocco D): con dei voli
// apre l'editor dei Trasporti già compilato, una tratta alla volta; senza
// voli apre l'editor delle Prenotazioni con codice e data. Salva sempre
// l'utente: niente viene scritto da solo.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/bookings/editor/trip_reservation_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/editor/trip_transport_editor.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'trip_confirmation_parser.dart';
import 'trip_paste_flight_times.dart';
import 'trip_paste_confirmation_sheet.dart';

/// Le tratte trovate come trasporti nuovi (id vuoto: l'editor li crea).
List<TripTransport> tripTransportsFromConfirmation(
  TripConfirmation c, {
  required String tripId,
  required String uid,
  required DateTime today,
}) => [
  for (final leg in c.legs)
    TripTransport(
      tripId: tripId,
      createdByUid: uid,
      type: TripTransportType.flight,
      status: TripBookingStatus.booked,
      departureDate: c.date ?? today,
      from: TripSectionPlace(name: leg.from),
      to: TripSectionPlace(name: leg.to),
      departureTime: leg.departureTime,
      arrivalTime: leg.arrivalTime,
      // Giro 20 (punto 35): giorno di arrivo e fusi, se si riconoscono.
      arrivalDate: amaterasuModuliChiariEnabled
          ? tripPasteFlightArrival(leg, c.date ?? today)
          : null,
      extras: amaterasuModuliChiariEnabled
          ? tripPasteFlightExtras(leg)
          : const TripTransportExtras(),
      carrier: leg.carrier,
      number: leg.number,
      bookingCode: c.code,
    ),
];

/// Incolla, poi apre gli editor già compilati.
Future<void> tripPasteConfirmationFlow(
  BuildContext context,
  WidgetRef ref,
  String tripId,
) async {
  final found = await showTripPasteConfirmation(context);
  if (found == null || !context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final currency =
      amaterasuDefaultEntryCurrency(context) ??
      ref.read(tripStaysTripInfoProvider(tripId))?.currency ??
      'EUR';
  final names = ref.read(tripStaysMemberNamesProvider(tripId));
  final places = ref.read(amaterasuPlaceSearchProvider);
  if (found.legs.isNotEmpty) {
    final store = ref.read(tripTransportsStoreProvider);
    final uid = store.currentUid;
    if (uid == null) return;
    final legs = tripTransportsFromConfirmation(
      found,
      tripId: tripId,
      uid: uid,
      today: DateTime.now(),
    );
    for (final leg in legs) {
      if (!context.mounted) return;
      final saved = await showTripSectionEditor(
        context,
        TripTransportEditor(
          tripId: tripId,
          authorUid: uid,
          memberNames: names,
          places: places,
          defaultCurrency: currency,
          initial: leg,
          onSave: store.create,
        ),
      );
      if (!saved) return;
      showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
    }
    return;
  }
  final store = ref.read(tripReservationsStoreProvider);
  final uid = store.currentUid;
  if (uid == null || !context.mounted) return;
  final saved = await showTripSectionEditor(
    context,
    TripReservationEditor(
      tripId: tripId,
      authorUid: uid,
      memberNames: names,
      places: places,
      defaultCurrency: currency,
      initial: TripReservation(
        tripId: tripId,
        createdByUid: uid,
        name: '',
        category: TripReservationCategory.values.first,
        status: TripBookingStatus.booked,
        date: found.date,
        bookingCode: found.code,
      ),
      onSave: store.create,
    ),
  );
  if (saved) showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
}
