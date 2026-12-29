// Giro 20, gruppo E (punto 70): Ristoranti. Sul telefono la card riassume
// (S76) e "Crea spesa" / "Collega spesa" sono solo nel dettaglio (S78);
// nel dettaglio al massimo 3 azioni in vista, le altre in "Altre azioni"
// (S77, componente comune di tutte le sezioni).

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_status.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import '../sections/support/fake_section_store.dart';
import '../restaurants/trip_restaurants_page_test.dart' show open;

const _full = TripRestaurant(
  id: 'r1',
  tripId: 't1',
  createdByUid: 'anna',
  name: 'Ramen Ichi',
  status: TripRestaurantStatus.toTry,
  place: TripSectionPlace(name: 'Ramen Ichi', latitude: 35, longitude: 135),
  phone: '+81 75 000',
  website: 'https://ramen.example',
  cuisine: 'Ramen',
  notes: 'Coda lunga la sera',
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  group(
    'giro 20 E (70)',
    () {
      for (final width in [360.0, 390.0, 1280.0]) {
        testWidgets('short card, expense and actions at $width', (
          tester,
        ) async {
          await open(tester, width: width, items: [_full]);
          final card = find.byKey(const Key('restaurant-card-r1'));
          expect(card, findsOneWidget);
          // S76, S78: the card has no notes and no expense buttons.
          expect(
            find.descendant(
              of: card,
              matching: find.text('Coda lunga la sera'),
            ),
            findsNothing,
          );
          expect(
            find.descendant(
              of: card,
              matching: find.byKey(const Key('restaurant-expense-create-r1')),
            ),
            findsNothing,
          );
          if (width < 600) {
            await tapKey(tester, 'restaurant-quick-detail-r1');
          } else {
            await tester.tap(card);
            await tester.pumpAndSettle();
          }
          expect(
            find.byKey(const Key('restaurant-expense-create-r1')),
            findsOneWidget,
          );
          // S77: Elimina is behind "Altre azioni".
          expect(find.byKey(const Key('info-actions-more')), findsOneWidget);
          expect(
            find.byKey(const Key('restaurant-detail-delete-r1')),
            findsNothing,
          );
          await tapKey(tester, 'info-actions-more');
          expect(
            find.byKey(const Key('restaurant-detail-delete-r1')),
            findsOneWidget,
          );
        });
      }
    },
    skip: !(amaterasu210 && amaterasuPreview && amaterasuPuntiMinoriEnabled),
  );
}
