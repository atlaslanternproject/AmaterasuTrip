// Tipo di pagina (AmaterasuPageKind) per ogni rotta dentro le shell: le
// shell avvolgono la pagina aperta nella cornice comune con questa
// larghezza. Mappe e itinerario usano tutto lo spazio; griglie di card e
// pagine col pannello "info" sono larghe; il resto è un elenco; nuovo
// viaggio e moduli brevi sono stretti.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';

/// Sections with card grids and the info panel on the right.
const _wideSections = {
  'bookings',
  'checklists',
  'expenses',
  'hotels',
  'memories',
  'notes',
  'restaurants',
  'saved-places',
  'shopping',
  'transport',
  // Giro 2: il Meteo ha il pannello info con il giorno scelto.
  if (amaterasuInfoPanelV2Enabled) 'weather',
};

/// Trip settings pages with the info panel (terzo giro, blocco A).
const _wideSettings = {if (amaterasuViaggiatoriV2Enabled) 'travellers'};

AmaterasuPageKind amaterasuPageKindFor(String location) {
  final path = Uri.parse(location).path;
  final parts = path.split('/').where((p) => p.isNotEmpty).toList();
  if (parts.isEmpty) return AmaterasuPageKind.list;
  if (parts.first != 'trips') {
    // Home globale: card dei viaggi in griglia.
    return parts.first == 'home'
        ? AmaterasuPageKind.wide
        : AmaterasuPageKind.list;
  }
  if (parts.length == 1) return AmaterasuPageKind.wide; // I miei viaggi
  if (parts[1] == 'create') return AmaterasuPageKind.form;
  if (parts.length == 2) return AmaterasuPageKind.wide; // Home del viaggio
  final area = parts[2];
  if (area == 'itinerary') return AmaterasuPageKind.full;
  if (area == 'bucket-list') return AmaterasuPageKind.wide;
  if (area == 'settings' &&
      parts.length == 4 &&
      _wideSettings.contains(parts[3])) {
    return AmaterasuPageKind.wide;
  }
  if (area == 'more' && parts.length > 3) {
    final section = parts[3];
    if (section == 'map') return AmaterasuPageKind.full;
    if (_wideSections.contains(section)) return AmaterasuPageKind.wide;
  }
  return AmaterasuPageKind.list;
}
