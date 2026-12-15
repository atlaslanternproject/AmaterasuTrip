// Riepilogo del viaggio da stampare o salvare come PDF (tappa 3c): titolo,
// destinazione e date, tabelle di alloggi, trasporti, prenotazioni e
// ristoranti prenotati in ordine di data (annullati esclusi) e i link dei
// ricordi (cartella del viaggio e album). Solo testo HTML, nessun dato salvato.

import 'package:amaterasutrip/core/files/amaterasu_print_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_export_data.dart';
import 'trip_pdf_parts.dart';

/// Trip fields shown at the top.
class TripPdfTrip {
  const TripPdfTrip({
    required this.name,
    required this.destination,
    required this.start,
    required this.end,
    this.folderUrl,
  });

  final String name, destination;
  final DateTime start, end;

  /// Google Drive folder of the trip (memories), if any.
  final String? folderUrl;
}

abstract final class TripPdfSummary {
  static const _esc = _Escape();

  static String _link(String url, String label) {
    final ok = url.startsWith('https://') || url.startsWith('http://');
    return ok
        ? '<a href="${_esc.convert(url)}">${_esc.convert(label)}</a>'
        : _esc.convert(label);
  }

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
  }) {
    bool want(TripPdfPart p) => parts == null || parts.contains(p);
    String when(DateTime? day, String? time) => day == null
        ? ''
        : [dayOf(day), if (time != null) timeOf(time)].join(' ');
    final out = StringBuffer(intro);
    void table(
      TripPdfPart part,
      String title,
      List<String> header,
      List<List<String>> rows,
    ) {
      if (rows.isEmpty || !want(part)) return;
      out.write('<h2>${_esc.convert(title)}</h2>');
      out.write(amaterasuPrintTable(header, rows));
    }

    final stays =
        data.stays.where((s) => s.status != TripStayStatus.cancelled).toList()
          ..sort((a, b) => a.checkInDate.compareTo(b.checkInDate));
    table(
      TripPdfPart.stays,
      l10n.tripMoreHotels,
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
    );
    final albums = data.memories.where((m) => m.isAlbum && m.url != null);
    final folder = trip.folderUrl;
    if (want(TripPdfPart.memories) && (folder != null || albums.isNotEmpty)) {
      out.write('<h2>${_esc.convert(l10n.tripMoreMemories)}</h2><ul>');
      if (folder != null) {
        out.write(
          '<li>${_link(folder, l10n.exportPdfFolder)}: '
          '${_esc.convert(folder)}</li>',
        );
      }
      for (final a in albums) {
        out.write(
          '<li>${_link(a.url!, a.title ?? a.url!)}: '
          '${_esc.convert(a.url!)}</li>',
        );
      }
      out.write('</ul>');
    }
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

/// Escapes with the shared print module.
class _Escape {
  const _Escape();

  String convert(String value) => amaterasuPrintEscape(value);
}
