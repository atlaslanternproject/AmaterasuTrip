// I tre gruppi della griglia "Altro" (Organizza, Strumenti, Viaggio) fatti
// con le voci di trip_more_items.dart; nessuna voce sparisce.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'trip_more_items.dart';

/// The three groups of the grid (step 6h): title and voices.
List<(String, List<TripMoreItem>)> tripMoreGroups(
  AppLocalizations l10n,
  String tripId, {
  bool desktop = false,
}) {
  final all = {for (final i in tripMoreItems(l10n, tripId)) i.id: i};
  List<TripMoreItem> pick(List<String> ids) => [for (final id in ids) all[id]!];
  return [
    (
      l10n.tripMoreGroupOrganize,
      pick([
        'hotels',
        'transport',
        'bookings',
        'restaurants',
        'saved-places',
        'shopping',
        'checklists',
        'notes',
        'memories',
        'expenses',
      ]),
    ),
    (
      l10n.tripMoreGroupTools,
      pick([
        'convert',
        'weather',
        'country-info',
        'stats',
        'export',
        if (amaterasuToolsV2Enabled && !amaterasuEsportaUnicoEnabled)
          'calendar',
      ]),
    ),
    (
      l10n.tripMoreGroupTrip,
      pick([
        'map',
        'audit',
        // Giro 20 (S88): on the computer it is already in the side bar.
        if (!(desktop && amaterasuPuntiMinoriEnabled)) 'settings',
        if (amaterasuPiccoliEnabled) 'travellers',
      ]),
    ),
  ];
}
