// Guardiano del pannello info (giro 2 del 16/12): ogni pagina a elenco del
// viaggio deve avere sul computer il pannello comune (attraverso
// TripSectionList o AmaterasuInfoLayout / AmaterasuInfoPanel). Una pagina
// nuova a elenco va aggiunta qui.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const _root = 'lib/features/trips';

/// Page (or its list) -> where the panel comes from.
const _pages = {
  'presentation/pages/workspace/more/bookings/trip_bookings_page.dart',
  'presentation/pages/workspace/more/checklists/trip_checklists_page.dart',
  'presentation/pages/workspace/more/memories/trip_memories_page.dart',
  'presentation/pages/workspace/more/notes/trip_notes_page.dart',
  'presentation/pages/workspace/more/restaurants/trip_restaurants_page.dart',
  'presentation/pages/workspace/more/saved_places/trip_saved_places_page.dart',
  'presentation/pages/workspace/more/shopping/trip_shopping_tab.dart',
  'presentation/pages/workspace/more/transport/trip_transport_page.dart',
  'presentation/pages/workspace/more/hotels/widgets/trip_stays_list.dart',
  'presentation/pages/workspace/bucket_list/bucket_method_page_view.dart',
  'itinerary/presentation/trip_itinerary_wide.dart',
  'map/trip_map_view.dart',
  'tools/weather/trip_weather_body.dart',
  'presentation/pages/workspace/settings/travellers/trip_travellers_settings_page.dart',
};

void main() {
  test('ogni pagina a elenco ha il pannello info comune', () {
    final missing = <String>[];
    for (final page in _pages) {
      final text = File('$_root/$page').readAsStringSync();
      final ok = [
        'TripSectionList<',
        'AmaterasuInfoLayout',
        'AmaterasuInfoPanel',
        'TripStaysInfoPanel',
        'TripMapWithPanel',
        '_withBucketPanel',
      ].any(text.contains);
      if (!ok) missing.add(page);
    }
    expect(missing, isEmpty, reason: 'pagine senza pannello info');
  });

  test('un solo pannello: nessuna copia del contenitore fuori dal core', () {
    final copies = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final path = f.path.replaceAll('\\', '/');
      if (path.endsWith('amaterasu_info_panel.dart')) continue;
      if (f.readAsStringSync().contains('class AmaterasuInfo')) {
        copies.add(path);
      }
    }
    expect(copies, isEmpty);
  });
}
