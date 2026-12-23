// Riepilogo del viaggio da stampare o salvare come PDF (tappa 3c): titolo,
// destinazione e date, tabelle di alloggi, trasporti, prenotazioni e
// ristoranti prenotati in ordine di data (annullati esclusi) e i link dei
// ricordi (cartella del viaggio e album). Solo testo HTML, nessun dato salvato.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/files/amaterasu_print_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_export_data.dart';
import 'trip_pdf_parts.dart';
import 'trip_pdf_cost_column.dart';
import 'trip_pdf_costs.dart';
import 'trip_pdf_trip.dart';
import 'trip_pdf_lists.dart';

export 'trip_pdf_trip.dart' show TripPdfTrip;

abstract final class TripPdfSummary {
  static String html({
    required TripPdfTrip trip,
    required TripExportData data,
    required AppLocalizations l10n,
    required String Function(DateTime day) dayOf,
    required String Function(String hhmm) timeOf,
    required DateTime now,
    String extra = '',
    Set<TripPdfPart>? parts,
    bool codes = true,
    String intro = '',
    TripPdfCosts? costs,
  }) {
    bool want(TripPdfPart p) =>
        (parts == null && tripPdfVisibleParts.contains(p)) ||
        (parts?.contains(p) ?? false);
    String when(DateTime? day, String? time) => day == null
        ? ''
        : [dayOf(day), if (time != null) timeOf(time)].join(' ');
    final out = StringBuffer(intro);
    void table(
      TripPdfPart? part,
      String title,
      List<String> header,
      List<List<String>> rows, [
      List<TripPdfCostOf> of = const [],
    ]) {
      if (rows.isEmpty || (part != null && !want(part))) return;
      final (h, r) = tripPdfWithCosts(costs, l10n, header, rows, of);
      out.write('<h2>${amaterasuPrintEscape(title)}</h2>');
      out.write(amaterasuPrintTable(h, r));
    }

    TripPdfCostOf cost(int? minor, String? currency, String? expenseId) =>
        (planned: TripPdfCosts.planned(minor, currency), expenseId: expenseId);

    final stays =
        data.stays.where((s) => s.status != TripStayStatus.cancelled).toList()
          ..sort((a, b) => a.checkInDate.compareTo(b.checkInDate));
    table(
      TripPdfPart.stays,
      amaterasuPiccoli210Enabled ? l10n.tripStaysShort : l10n.tripMoreHotels,
      [
        l10n.exportPdfName,
        'Check-in',
        'Check-out',
        l10n.statsNights,
        l10n.exportPdfPlace,
        if (codes) l10n.exportPdfCode,
      ],
      [
        for (final s in stays)
          [
            s.name,
            when(s.checkInDate, s.checkInTime),
            when(s.checkOutDate, s.checkOutTime),
            '${s.nights}',
            s.address ?? s.city ?? '',
            if (codes) s.confirmationCode ?? '',
          ],
      ],
      [
        for (final s in stays)
          cost(s.estimatedCostMinorUnits, s.estimatedCostCurrency, s.expenseId),
      ],
    );
    final transports =
        data.transports
            .where((t) => t.status != TripBookingStatus.cancelled)
            .toList()
          ..sort((a, b) => a.departureDate.compareTo(b.departureDate));
    table(
      TripPdfPart.transports,
      l10n.tripMoreTransport,
      [
        l10n.exportPdfName,
        l10n.exportPdfRoute,
        l10n.exportPdfDeparture,
        l10n.exportPdfArrival,
        if (codes) l10n.exportPdfCode,
      ],
      [
        for (final t in transports)
          [
            TripTransportLabels.title(t, l10n),
            t.route,
            when(t.departureDate, t.departureTime),
            when(t.arrivalDate, t.arrivalTime),
            if (codes) t.bookingCode ?? '',
          ],
      ],
      [
        for (final t in transports)
          cost(t.estimatedCostMinorUnits, t.estimatedCostCurrency, t.expenseId),
      ],
    );
    final reservations =
        data.reservations
            .where((r) => r.status != TripBookingStatus.cancelled)
            .toList()
          ..sort((a, b) => (a.date ?? now).compareTo(b.date ?? now));
    table(
      TripPdfPart.reservations,
      l10n.tripMoreBookings,
      [
        l10n.exportPdfName,
        l10n.exportPdfWhen,
        l10n.exportPdfPlace,
        if (codes) l10n.exportPdfCode,
      ],
      [
        for (final r in reservations)
          [
            r.name,
            when(r.date, r.time),
            r.place.name ?? r.place.address ?? '',
            if (codes) r.bookingCode ?? '',
          ],
      ],
      [
        for (final r in reservations)
          cost(r.estimatedCostMinorUnits, r.estimatedCostCurrency, r.expenseId),
      ],
    );
    final restaurants =
        data.restaurants.where((r) => r.reservationDate != null).toList()
          ..sort((a, b) => a.reservationDate!.compareTo(b.reservationDate!));
    table(
      TripPdfPart.restaurants,
      l10n.tripMoreRestaurants,
      [l10n.exportPdfName, l10n.exportPdfWhen, l10n.exportPdfPlace],
      [
        for (final r in restaurants)
          [
            r.name,
            when(r.reservationDate, r.reservationTime),
            r.place.name ?? r.place.address ?? '',
          ],
      ],
      [
        for (final r in restaurants)
          cost(r.estimatedCostMinorUnits, r.estimatedCostCurrency, r.expenseId),
      ],
    );
    // Blocco C: shopping with a cost (only with the costs).
    final shopping = costs == null
        ? const []
        : data.shopping
              .where(
                (i) => i.estimatedCostMinorUnits != null || i.expenseId != null,
              )
              .toList();
    table(
      null,
      l10n.tripMoreShopping,
      [l10n.exportPdfName, l10n.exportPdfPlace],
      [
        for (final i in shopping) [i.name, i.where ?? ''],
      ],
      [
        for (final i in shopping)
          cost(i.estimatedCostMinorUnits, i.estimatedCostCurrency, i.expenseId),
      ],
    );
    if (want(TripPdfPart.memories)) {
      out.write(tripPdfMemories(trip, data.memories, l10n));
    }
    out.write(tripPdfLists(data, l10n, want));
    // Spese v2: il report spese in coda (HTML già protetto da chi lo scrive).
    out.write(extra);
    return amaterasuPrintPage(
      title: trip.name,
      subtitle:
          '${trip.destination} · ${dayOf(trip.start)} - ${dayOf(trip.end)}\n'
          '${l10n.exportPdfGenerated(dayOf(now))}',
      body: out.toString(),
    );
  }
}
