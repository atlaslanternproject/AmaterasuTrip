// Voci della pagina "Altro" scritte una volta: l'elenco di oggi e i tre gruppi
// della griglia (Organizza, Strumenti, Viaggio, in trip_more_groups.dart);
// nessuna voce sparisce.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

// Icone arrotondate con il loro interruttore.
const _round = amaterasuRoundedIconsEnabled;

class TripMoreItem {
  const TripMoreItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.id,
    required this.route,
    this.requestsOf,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  /// Last part of the route (e.g. 'hotels'), used by the groups.
  final String id;
  final String route;

  /// Giro 15 (2.1.4): the trip whose join requests the icon counts.
  final String? requestsOf;
}

/// Every voice of "Altro", in the order of today.
List<TripMoreItem> tripMoreItems(AppLocalizations l10n, String tripId) => [
  TripMoreItem(
    title: l10n.tripMapTitle,
    subtitle: l10n.tripMapSubtitle,
    icon: _round ? Icons.map_rounded : Icons.map_outlined,
    id: 'map',
    route: '/trips/$tripId/more/map',
  ),
  TripMoreItem(
    title: l10n.tripExpensesTitle,
    subtitle: l10n.tripExpensesSubtitle,
    icon: _round ? Icons.receipt_long_rounded : Icons.receipt_long_outlined,
    id: 'expenses',
    route: '/trips/$tripId/more/expenses',
  ),
  TripMoreItem(
    title: l10n.tripMoreRestaurants,
    subtitle: l10n.tripMoreRestaurantsSubtitle,
    icon: Icons.restaurant_rounded,
    id: 'restaurants',
    route: '/trips/$tripId/more/restaurants',
  ),
  TripMoreItem(
    title: amaterasuPiccoliEnabled ? l10n.tripStaysShort : l10n.tripMoreHotels,
    subtitle: l10n.tripMoreHotelsSubtitle,
    icon: Icons.hotel_rounded,
    id: 'hotels',
    route: '/trips/$tripId/more/hotels',
  ),
  TripMoreItem(
    title: l10n.tripMoreShopping,
    subtitle: l10n.tripMoreShoppingSubtitle,
    icon: Icons.shopping_bag_rounded,
    id: 'shopping',
    route: '/trips/$tripId/more/shopping',
  ),
  TripMoreItem(
    title: l10n.tripMoreChecklists,
    subtitle: l10n.tripMoreChecklistsSubtitle,
    icon: Icons.checklist_rounded,
    id: 'checklists',
    route: '/trips/$tripId/more/checklists',
  ),
  TripMoreItem(
    title: l10n.tripMoreTransport,
    subtitle: l10n.tripMoreTransportSubtitle,
    icon: Icons.train_rounded,
    id: 'transport',
    route: '/trips/$tripId/more/transport',
  ),
  TripMoreItem(
    title: l10n.tripMoreBookings,
    subtitle: l10n.tripMoreBookingsSubtitle,
    icon: Icons.confirmation_number_rounded,
    id: 'bookings',
    route: '/trips/$tripId/more/bookings',
  ),
  TripMoreItem(
    title: l10n.tripMoreSavedPlaces,
    subtitle: l10n.tripMoreSavedPlacesSubtitle,
    icon: Icons.bookmark_rounded,
    id: 'saved-places',
    route: '/trips/$tripId/more/saved-places',
  ),
  TripMoreItem(
    title: l10n.tripMoreMemories,
    subtitle: l10n.tripMoreMemoriesSubtitle,
    icon: Icons.photo_library_rounded,
    id: 'memories',
    route: '/trips/$tripId/more/memories',
  ),
  TripMoreItem(
    title: l10n.tripMoreNotes,
    subtitle: l10n.tripMoreNotesSubtitle,
    icon: Icons.notes_rounded,
    id: 'notes',
    route: '/trips/$tripId/more/notes',
  ),
  TripMoreItem(
    title: l10n.tripMoreConvert,
    subtitle: l10n.tripMoreConvertSubtitle,
    icon: Icons.currency_exchange_rounded,
    id: 'convert',
    route: '/trips/$tripId/more/convert',
  ),
  TripMoreItem(
    title: l10n.tripMoreWeather,
    subtitle: l10n.tripMoreWeatherSubtitle,
    icon: Icons.wb_sunny_rounded,
    id: 'weather',
    route: '/trips/$tripId/more/weather',
  ),
  TripMoreItem(
    title: l10n.tripMoreCountryInfo,
    subtitle: l10n.tripMoreCountryInfoSubtitle,
    icon: Icons.public_rounded,
    id: 'country-info',
    route: '/trips/$tripId/more/country-info',
  ),
  TripMoreItem(
    title: l10n.tripMoreExport,
    subtitle: l10n.tripMoreExportSubtitle,
    icon: Icons.ios_share_rounded,
    id: 'export',
    route: '/trips/$tripId/more/export',
  ),
  // Esporta unico (quinto giro): the calendar is inside Esporta.
  if (amaterasuToolsV2Enabled && !amaterasuEsportaUnicoEnabled)
    TripMoreItem(
      title: l10n.tripMoreCalendar,
      subtitle: l10n.tripMoreCalendarSubtitle,
      icon: Icons.event_available_rounded,
      id: 'calendar',
      route: '/trips/$tripId/more/calendar',
    ),
  TripMoreItem(
    title: l10n.tripMoreStats,
    subtitle: l10n.tripMoreStatsSubtitle,
    icon: Icons.insights_rounded,
    id: 'stats',
    route: '/trips/$tripId/more/stats',
  ),
  TripMoreItem(
    title: amaterasuFormattatoriEnabled ? l10n.glossAudit : l10n.tripMoreAudit,
    subtitle: l10n.tripMoreAuditSubtitle,
    icon: Icons.history_rounded,
    id: 'audit',
    route: '/trips/$tripId/more/audit',
  ),
  // Settimo giro (M33): "Viaggiatori" in the group "Viaggio", as the board.
  if (amaterasuPiccoliEnabled)
    TripMoreItem(
      title: l10n.tripSettingsTravellers,
      subtitle: l10n.tripSettingsTravellersShort,
      icon: _round ? Icons.group_rounded : Icons.group_outlined,
      id: 'travellers',
      requestsOf: tripId,
      route: amaterasuImpostazioniUnicheEnabled
          ? '/trips/$tripId/more/travellers'
          : '/trips/$tripId/settings/travellers',
    ),
  TripMoreItem(
    title: l10n.tripMoreSettings,
    subtitle: l10n.tripMoreSettingsSubtitle,
    icon: Icons.settings_rounded,
    id: 'settings',
    route: '/trips/$tripId/settings',
  ),
];
