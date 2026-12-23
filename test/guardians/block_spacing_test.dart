// Guardiano dello spazio tra i riquadri (giro 11, C2): tra due riquadri
// vicini, uno sotto l'altro, c'è sempre lo spazio standard
// (AmaterasuBlockStack.gap). Se fallisce: metti i riquadri dentro
// AmaterasuBlockStack invece di aggiungere spazi a mano.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/bookings/trip_bookings_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation_category.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/budget/support/fake_budget_api.dart';
import '../features/trips/sections/support/fake_section_store.dart';

/// Every box (field, card) right under another one keeps at least the gap.
void expectSpaced(WidgetTester tester, Finder boxes) {
  final rects = [
    for (final e in boxes.evaluate())
      tester.getRect(find.byWidget(e.widget).first),
  ];
  expect(rects.length, greaterThan(1));
  for (final b in rects) {
    Rect? above;
    for (final a in rects) {
      final side = a.left < b.right && b.left < a.right;
      if (!side || a.bottom > b.top + 0.5 || identical(a, b)) continue;
      if (above == null || a.bottom > above.bottom) above = a;
    }
    if (above == null) continue;
    expect(
      b.top - above.bottom,
      greaterThanOrEqualTo(AmaterasuBlockStack.gap - 0.5),
      reason: 'riquadri attaccati: $above e $b',
    );
  }
}

void main() {
  const skip = !amaterasuEditorCentraleEnabled;
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('Shopping: i campi dell\'editor', skip: skip, (tester) async {
    bigWindow(tester, width: 390);
    await tester.pumpWidget(
      sectionsTestApp(
        const TripShoppingPage(tripId: 't1'),
        overrides: [
          tripShoppingStoreProvider.overrideWithValue(
            FakeSectionStore<TripShoppingItem>(items: const []),
          ),
          tripPackingStoreProvider.overrideWithValue(
            FakeSectionStore<TripPackingItem>(items: const []),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tapKey(tester, 'shopping-add');
    expectSpaced(tester, find.byType(InputDecorator));
  });

  for (final quick in [true, false]) {
    testWidgets('Spese: Importo e nome (veloce $quick)', skip: skip, (
      tester,
    ) async {
      bigWindow(tester, width: 390);
      await tester.pumpWidget(
        budgetTestApp(
          SingleChildScrollView(
            child: SpeseV2ExpenseForm(
              api: FakeBudgetApi(),
              currency: 'EUR',
              quick: quick,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expectSpaced(tester, find.byType(InputDecorator));
    });
  }

  testWidgets('Prenotazioni: "Incolla una conferma" e la card', skip: skip, (
    tester,
  ) async {
    bigWindow(tester, width: 390);
    final store = FakeSectionStore<TripReservation>(
      items: [
        TripReservation(
          id: 'r1',
          tripId: 't1',
          createdByUid: 'anna',
          name: 'Museo',
          category: TripReservationCategory.entry,
          status: TripBookingStatus.booked,
        ),
      ],
    );
    await tester.pumpWidget(
      sectionsTestApp(
        TripBookingsPage(tripId: 't1', today: DateTime(2027, 4, 1)),
        overrides: [tripReservationsStoreProvider.overrideWithValue(store)],
      ),
    );
    await tester.pumpAndSettle();
    final button = tester.getRect(find.byKey(const Key('paste-open')));
    final card = tester.getRect(find.byKey(const Key('reservation-card-r1')));
    expect(
      card.top - button.bottom,
      greaterThanOrEqualTo(AmaterasuBlockStack.gap - 0.5),
    );
  });
}
