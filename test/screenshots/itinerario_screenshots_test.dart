// Fotografia dell'Itinerario su computer (sesto giro, blocco C, G16) a
// 1440x900: giorni, giorno scelto e mappa del giorno. La mappa di Google
// non si disegna nei test: al suo posto un riquadro con le tappe numerate.
// Di serie è saltato; per rifarla vedi screenshot_kit.dart.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/itinerary/data/trip_itinerary_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_ref.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_screen.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_canvas.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_point.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/itinerary/support/itinerary_fixtures.dart';
import '../features/trips/sections/support/fake_section_store.dart';
import 'screenshot_kit.dart';

Widget _mapStandIn(
  List<TripMapPoint> points,
  List<List<TripMapPoint>> routes,
  ValueChanged<TripMapPoint> onSelect,
  Set<String> dimmed,
) => ColoredBox(
  color: AmaterasuColors.surfaceCard,
  child: Wrap(
    spacing: 12,
    runSpacing: 12,
    children: [
      for (final p in points)
        CircleAvatar(
          backgroundColor: AmaterasuColors.accentBudget,
          child: Text('${p.number ?? ''}'),
        ),
    ],
  ),
);

void main() {
  setUpAll(screenshotFonts);

  testWidgets('itinerario 1440x900', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await screenshot(
      tester,
      const TripItineraryScreen(tripId: 't1'),
      const Size(1440, 900),
      'itinerario_1440x900',
      overrides: sectionsTestOverrides(
        overrides: [
          tripItineraryStoreProvider.overrideWithValue(
            FakeSectionStore<TripItineraryItem>(items: itineraryItems),
          ),
          tripMapLoaderProvider.overrideWithValue(
            (id) async => (
              points: const <TripMapPoint>[],
              withoutPosition: const <TripItineraryRef>[],
              catalog: [
                ...itineraryCatalog,
                // Nono giro, blocco F: un nome tutto maiuscolo nei giorni.
                TripItineraryRef(
                  section: TripSearchSection.stays,
                  refId: 'nikko',
                  title: 'HOTEL NIKKO HIMEJI',
                  day: itineraryStart,
                  endDay: itineraryDay(2),
                ),
              ],
            ),
          ),
          tripMapCanvasProvider.overrideWithValue(_mapStandIn),
          tripSearchUidProvider.overrideWithValue('anna'),
          tripProvider('t1').overrideWith(
            (ref) => Stream.value(
              Trip(
                id: 't1',
                name: 'Giappone',
                destination: 'Kyoto',
                startDate: itineraryStart,
                endDate: itineraryDay(2),
                currency: 'EUR',
                ownerUid: 'owner',
                status: TripStatus.active,
                createdAt: null,
                updatedAt: null,
              ),
            ),
          ),
        ],
      ),
    );
  }, skip: !amaterasuPreview);
}
