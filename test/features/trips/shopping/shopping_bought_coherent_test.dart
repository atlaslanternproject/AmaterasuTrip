// Giro 11, A1 (2.0.1): "comprato" è SOLO il dato salvato. Un acquisto con
// una spesa collegata (anche solo prevista) non è comprato finché non lo si
// segna; il pulsante si tocca sempre, per segnare e per togliere, e non
// crea una seconda spesa. Riproduce il difetto del viaggio vero (Taccuino).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_origin.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sections/support/fake_section_store.dart';

const notebook = TripShoppingItem(
  id: 'nb',
  tripId: 't1',
  createdByUid: 'anna',
  name: 'Taccuino + Penna per timbri',
  expenseId: 'e1',
);

Future<FakeSectionStore<TripShoppingItem>> _open(
  WidgetTester tester,
  TripShoppingItem item,
) async {
  bigWindow(tester, width: 1000);
  final shop = FakeSectionStore<TripShoppingItem>(items: [item]);
  final pack = FakeSectionStore<TripPackingItem>(items: const []);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripShoppingPage(tripId: 't1'),
      overrides: [
        tripShoppingStoreProvider.overrideWithValue(shop),
        tripPackingStoreProvider.overrideWithValue(pack),
      ],
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  return shop;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'a linked expense alone is not "bought": counted as to buy',
    (tester) async {
      await _open(tester, notebook);
      expect(find.text('Da comprare'), findsOneWidget);
      expect(find.text('Segna comprato'), findsOneWidget);
      expect(find.textContaining('0 comprat'), findsOneWidget);
    },
    skip: !amaterasuDatiScorrimentoEnabled,
  );

  testWidgets(
    'marking it bought keeps the expense and opens no second one',
    (tester) async {
      final shop = await _open(tester, notebook);
      await tapKey(tester, 'shopping-done-nb');
      final saved = shop.updated.single;
      expect(saved.bought, isTrue);
      expect(saved.expenseId, 'e1');
      expect(find.byType(SpeseV2ExpenseForm), findsNothing);
    },
    skip: !amaterasuDatiScorrimentoEnabled,
  );

  testWidgets(
    'bought: one state on the card, and it can be taken back',
    (tester) async {
      final shop = await _open(
        tester,
        notebook.toggled('anna'),
      );
      // One "Comprato" (the pill), the button offers the way back.
      expect(find.text('Comprato'), findsOneWidget);
      expect(find.text('Segna da comprare'), findsOneWidget);
      await tapKey(tester, 'shopping-done-nb');
      final saved = shop.updated.single;
      expect(saved.bought, isFalse);
      expect(saved.expenseId, 'e1', reason: 'the expense is never deleted');
    },
    skip: !amaterasuDatiScorrimentoEnabled,
  );

  test('toggled keeps the link to the checklist (origin)', () {
    const origin = TripSectionOrigin(section: 'checklists', id: 'c1');
    const item = TripShoppingItem(
      id: 'x',
      tripId: 't1',
      createdByUid: 'anna',
      name: 'Adattatore',
      origin: origin,
    );
    expect(item.toggled('anna').origin, origin);
    expect(item.toggled('anna').toggled(null).origin, origin);
  });

  testWidgets(
    'tapping "Segna comprato" on the card shows one Comprato only',
    (tester) async {
      await _open(tester, notebook);
      expect(find.text('Comprato'), findsNothing);
      expect(find.byKey(const Key('shopping-done-nb')), findsOneWidget);
    },
    skip: !amaterasuDatiScorrimentoEnabled,
  );
}
