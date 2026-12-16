// Suggerimenti di Hikari (blocco J): quale suggerimento per quale schermata (dal
// percorso della pagina) e il suo testo, scritto a mano nei file di
// traduzione. Per aggiungerne uno: un id nuovo qui e la sua chiave tip*.

import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The tip id of the page at [path] (without the trip id), or null.
String? hikariTipIdFor(String path) {
  final clean = path.split('?').first.split('#').first;
  if (clean == '/home') return 'home';
  if (clean == '/trips') return 'trips';
  if (clean == '/settings') return 'settings';
  final trip = RegExp(
    r'^/trips/(?!create(?:/|$))[^/]+(/.*)?$',
  ).firstMatch(clean);
  if (trip == null) return null;
  final rest = trip.group(1) ?? '';
  if (rest.isEmpty) return 'trip';
  if (rest == '/itinerary') return 'itinerary';
  if (rest == '/bucket-list') return 'bucket-list';
  if (rest == '/more') return 'more';
  final more = RegExp(r'^/more/([a-z-]+)$').firstMatch(rest);
  final id = more?.group(1);
  return id != null && hikariTipIds.contains(id) ? id : null;
}

/// Every tip, in the order of the pages.
const hikariTipIds = <String>{
  'home',
  'trips',
  'settings',
  'trip',
  'itinerary',
  'bucket-list',
  'more',
  'map',
  'expenses',
  'restaurants',
  'hotels',
  'shopping',
  'convert',
  'weather',
  'country-info',
  'search',
  'export',
  'calendar',
  'stats',
  'audit',
  'checklists',
  'transport',
  'bookings',
  'saved-places',
  'memories',
  'notes',
};

/// What Hikari says on the page with tip [id].
String hikariTipText(AppLocalizations l10n, String id) => switch (id) {
  'home' => l10n.tipHome,
  'trips' => l10n.tipTrips,
  'settings' => l10n.tipSettings,
  'trip' => l10n.tipTrip,
  'itinerary' => l10n.tipItinerary,
  'bucket-list' => l10n.tipBucketList,
  'more' => l10n.tipMore,
  'map' => l10n.tipMap,
  'expenses' => l10n.tipExpenses,
  'restaurants' => l10n.tipRestaurants,
  'hotels' => l10n.tipHotels,
  'shopping' => l10n.tipShopping,
  'convert' => l10n.tipConvert,
  'weather' => l10n.tipWeather,
  'country-info' => l10n.tipCountryInfo,
  'search' => l10n.tipSearch,
  'export' => l10n.tipExport,
  'calendar' => l10n.tipCalendar,
  'stats' => l10n.tipStats,
  'audit' => l10n.tipAudit,
  'checklists' => l10n.tipChecklists,
  'transport' => l10n.tipTransport,
  'bookings' => l10n.tipBookings,
  'saved-places' => l10n.tipSavedPlaces,
  'memories' => l10n.tipMemories,
  _ => l10n.tipNotes,
};
