// Righe di riepilogo sotto il titolo delle sezioni (blocco D, tavola
// Sezione): conteggi calcolati dagli elementi già letti, nessuna lettura in
// più. "In scadenza" = da prenotare con scadenza entro 7 giorni.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_status.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_bought_state.dart';

/// Giorni entro cui una prenotazione da fare è "in scadenza".
const tripBookingDueDays = 7;

/// Se [r] va prenotata entro [tripBookingDueDays] giorni da [today].
bool tripReservationDueSoon(TripReservation r, DateTime today) {
  final by = r.bookBy;
  if (r.status != TripBookingStatus.toBook || by == null) return false;
  final day = DateTime(today.year, today.month, today.day);
  return !by.isAfter(day.add(const Duration(days: tripBookingDueDays)));
}

abstract final class TripSectionSummaries {
  static String restaurants(AppLocalizations l10n, List<TripRestaurant> l) =>
      l10n.sectionsSummaryRestaurants(
        l.length,
        l.where((r) => r.status == TripRestaurantStatus.booked).length,
      );

  static String transport(AppLocalizations l10n, List<TripTransport> l) =>
      l10n.sectionsSummaryTransport(
        l.length,
        l.where((t) => t.status == TripBookingStatus.booked).length,
      );

  static String bookings(
    AppLocalizations l10n,
    List<TripReservation> l,
    DateTime today,
  ) {
    final due = l.where((r) => tripReservationDueSoon(r, today)).length;
    final base = l10n.sectionsSummaryBookings(l.length);
    return due == 0 ? base : '$base · ${l10n.sectionsSummaryExpiring(due)}';
  }

  static String places(AppLocalizations l10n, List<TripSavedPlace> l) =>
      l10n.sectionsSummaryPlaces(l.length);

  static String checklists(AppLocalizations l10n, List<TripChecklist> l) =>
      l10n.sectionsSummaryChecklists(l.length);

  static String notes(AppLocalizations l10n, List<TripNote> l) =>
      // Giro 20 (punto 48): private notes are counted too, so just "note".
      amaterasuDatiTestiEnabled
      ? l10n.sectionsSummaryNotesAll(l.length)
      : l10n.sectionsSummaryNotes(l.length);

  static String memories(AppLocalizations l10n, List<TripMemory> l) {
    final days = {
      for (final m in l)
        if (m.kind == TripMemoryKind.day && m.date != null)
          DateTime(m.date!.year, m.date!.month, m.date!.day),
    };
    return l10n.sectionsSummaryMemories(days.length);
  }

  static String shopping(AppLocalizations l10n, List<TripShoppingItem> l) =>
      // Ottavo giro, blocco G: "1 comprata" in the singular.
      amaterasuBugStatiEnabled
      ? (amaterasuPiccoli210Enabled
            ? l10n.sectionsSummaryShopping210
            : l10n.sectionsSummaryShoppingV2)(
          l.length,
          // Nono giro, blocco A (G8): counted like the card shows it.
          l
              .where(
                (s) => amaterasuDatiGiustiEnabled
                    ? tripShoppingBoughtShown(s)
                    : s.bought,
              )
              .length,
        )
      : l10n.sectionsSummaryShopping(l.length, l.where((s) => s.bought).length);
}
