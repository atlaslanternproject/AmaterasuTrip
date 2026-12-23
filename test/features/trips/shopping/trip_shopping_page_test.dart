// Test automatici della pagina Shopping: acquisto con per chi, budget e
// prezzo reale, "comprato" dalla card, spesa collegata dal prezzo reale,
// (la lista valigia è passata nella sezione Checklist).
// Casi, ad esempio: "new item with budget and real price".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/amaterasu_expense_dialog.dart';
import '../../../support/amaterasu_section_expense.dart';
import '../sections/support/fake_section_store.dart';

typedef Stores = (
  FakeSectionStore<TripShoppingItem>,
  FakeSectionStore<TripPackingItem>,
);

Future<Stores> open(
  WidgetTester tester, {
  List<TripShoppingItem> shopping = const [],
  List<TripPackingItem> packing = const [],
  double width = 1000,
}) async {
  bigWindow(tester, width: width);
  final original = FlutterError.onError;
  FlutterError.onError = (details) {
    if (!details.exceptionAsString().contains('ListTile background color')) {
      original?.call(details);
    }
  };
  addTearDown(() => FlutterError.onError = original);
  final shop = FakeSectionStore<TripShoppingItem>(items: shopping);
  final pack = FakeSectionStore<TripPackingItem>(items: packing);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripShoppingPage(tripId: 't1'),
      overrides: [
        tripShoppingStoreProvider.overrideWithValue(shop),
        tripPackingStoreProvider.overrideWithValue(pack),
      ],
    ),
  );
  await tester.pumpAndSettle();
  return (shop, pack);
}

const tea = TripShoppingItem(
  id: 'tea',
  tripId: 't1',
  createdByUid: 'anna',
  name: 'Tè matcha',
  forUid: 'bruno',
  estimatedCostMinorUnits: 1500,
  estimatedCostCurrency: 'JPY',
  actualCostMinorUnits: 1200,
  actualCostCurrency: 'JPY',
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('new item with budget and real price', (tester) async {
    final (shop, _) = await open(tester);
    await tapKey(tester, 'shopping-add');
    await reachKey(tester, 'shopping-name');
    await tester.enterText(find.byKey(const Key('shopping-name')), 'Kimono');
    await tapKey(tester, 'shopping-for-bruno');
    await reachKey(tester, 'shopping-where');
    await tester.enterText(find.byKey(const Key('shopping-where')), 'Gion');
    await reachKey(tester, 'shopping-budget-cost');
    await tester.enterText(find.byKey(const Key('shopping-budget-cost')), '80');
    await reachKey(tester, 'shopping-price-cost');
    await tester.enterText(find.byKey(const Key('shopping-price-cost')), '75');
    await tapKey(tester, 'shopping-save');
    final item = shop.created.single;
    expect(item.forUid, 'bruno');
    expect(item.where, 'Gion');
    expect(item.estimatedCostMinorUnits, 8000);
    expect(item.actualCostMinorUnits, 7500);
    expect(item.bought, isFalse);
  });

  testWidgets(
    'card shows prices; bought from the card; expense from the real price',
    (tester) async {
      final (shop, _) = await open(tester, shopping: [tea]);
      expect(find.text('Per Bruno'), findsOneWidget);
      expect(find.textContaining('Prezzo reale:'), findsOneWidget);
      await tapKey(tester, 'shopping-done-tea');
      expect(shop.updated.single.bought, isTrue);
      // Spese v2: marking it bought opens the expense already filled in;
      // before, it was "Crea spesa" on the card.
      if (!amaterasuSpeseV2Enabled) {
        await openSectionExpense(tester, 'shopping', 'tea');
      }
      final dialog = newExpenseDialog(tester);
      expect(dialog.category, 'shopping');
      expect(dialog.minorUnits, 1200);
      expect(dialog.currency, 'JPY');
    },
  );

  // 1.107.0: in the itinerary only with "where" (Info has the button too).
  testWidgets('itinerary button only when it has a place', (tester) async {
    const kimono = TripShoppingItem(
      id: 'kimono',
      tripId: 't1',
      createdByUid: 'anna',
      name: 'Kimono',
      where: 'Gion',
    );
    await open(tester, shopping: [tea, kimono]);
    if (amaterasuRitocchiEnabled) {
      // Giro 2: a purchase is not a stop of the itinerary; with a place
      // it has Google Maps instead.
      expect(
        find.byKey(const Key('shopping-quick-map-kimono')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('shopping-quick-map-tea')), findsNothing);
      expect(
        find.byKey(const Key('shopping-quick-itinerary-kimono')),
        findsNothing,
      );
      return;
    }
    expect(
      find.byKey(const Key('shopping-quick-itinerary-kimono')),
      findsOneWidget,
    );
    expect(find.byKey(const Key('shopping-quick-itinerary-tea')), findsNothing);
  });

  testWidgets('phone width without overflow', (tester) async {
    await open(tester, width: 360, shopping: [tea]);
    await tapKey(tester, 'shopping-add');
    expect(tester.takeException(), isNull);
  });

  testWidgets('free recipient, priority and who bought it', (tester) async {
    final (shop, _) = await open(
      tester,
      shopping: [
        const TripShoppingItem(
          id: 'b',
          tripId: 't1',
          createdByUid: 'anna',
          name: 'B item',
          priority: 'B',
        ),
        const TripShoppingItem(
          id: 'ss',
          tripId: 't1',
          createdByUid: 'anna',
          name: 'Z item',
          priority: 'SS',
          forUid: 'bruno',
          forText: 'Nonna',
          bought: true,
          boughtByUid: 'bruno',
        ),
      ],
    );
    // SS before B even if the name comes later (reading order: above, or
    // on the same row on the left, when the cards are side by side).
    final z = tester.getTopLeft(find.text('Z item'));
    final b = tester.getTopLeft(find.text('B item'));
    expect(z.dy < b.dy || (z.dy == b.dy && z.dx < b.dx), isTrue);
    expect(find.text('Per Bruno, Nonna'), findsOneWidget);
    expect(find.text('Comprato da Bruno'), findsOneWidget);
    await tapKey(tester, 'shopping-done-b');
    expect(shop.updated.single.boughtByUid, 'anna');
  });

  testWidgets('editor saves recipient text and priority', (tester) async {
    final (shop, _) = await open(tester);
    await tapKey(tester, 'shopping-add');
    await reachKey(tester, 'shopping-name');
    await tester.enterText(find.byKey(const Key('shopping-name')), 'Ventaglio');
    await reachKey(tester, 'shopping-for-text');
    await tester.enterText(find.byKey(const Key('shopping-for-text')), 'Nonna');
    await tapKey(tester, 'shopping-priority-S');
    await tapKey(tester, 'shopping-bought');
    await tapKey(tester, 'shopping-save');
    final item = shop.created.single;
    expect((item.forText, item.priority), ('Nonna', 'S'));
    expect((item.bought, item.boughtByUid), (true, 'anna'));
  });
}
