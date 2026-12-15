// Eventi .ics scelti e nome del file, in comune tra Esporta e "Aggiungi al
// calendario" (blocco F): stesse categorie, stesso ordine, stesso nome.

import 'trip_export_data.dart';
import 'trip_ics_events.dart';
import 'trip_ics_writer.dart';

/// The events of the [chosen] categories, in the order of Export.
List<TripIcsEvent> tripIcsEventsOf(
  TripIcsEvents build,
  TripExportData data,
  Set<TripIcsCategory> chosen,
) => [
  if (chosen.contains(TripIcsCategory.stays)) ...build.stays(data.stays),
  if (chosen.contains(TripIcsCategory.transports))
    ...build.transports(data.transports),
  if (chosen.contains(TripIcsCategory.reservations))
    ...build.reservations(data.reservations),
  if (chosen.contains(TripIcsCategory.restaurants))
    ...build.restaurants(data.restaurants),
];

/// "amaterasu-giappone-2027.ics" from the trip name.
String tripIcsFileName(String name) {
  final slug = name
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return 'amaterasu-${slug.isEmpty ? 'viaggio' : slug}.ics';
}
