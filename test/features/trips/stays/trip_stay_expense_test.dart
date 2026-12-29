// Test automatici della spesa collegata a un alloggio.
// Casi, ad esempio: "Crea spesa opens a prefilled shared expense", "linked expense shows title, amount and Vedi spesa".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_create_dialog.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_details_dialog.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';
import '../../../support/amaterasu_steps.dart';

/// Pre-existing, visual only warning of the budget create dialog.
const knownWarning = 'ListTile background color or ink splashes';

Map<String, dynamic> hotelExpense() => {
  'title': 'Hotel Kyoto',
  'snapshot': {
    'total': eur(36000),
    'status': 'paid',
    'shares': {'anna': eur(18000), 'bruno': eur(18000)},
    'advances': {'anna': eur(36000)},
  },
  'participantUids': ['anna', 'bruno'],
  'participantNames': {'anna': 'Anna', 'bruno': 'Bruno'},
  'category': 'accommodation',
};

Future<void> big(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1000, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final original = FlutterError.onError;
  FlutterError.onError = (details) {
    if (!details.exceptionAsString().contains(knownWarning)) {
      original?.call(details);
    }
  };
  addTearDown(() => FlutterError.onError = original);
}

void main() {
  testWidgets('Crea spesa opens a prefilled shared-only expense dialog', (
    tester,
  ) async {
    await big(tester);
    final budget = FakeBudgetApi(
      uid: 'anna',
      members: [
        {'uid': 'anna', 'name': 'Anna'},
        {'uid': 'bruno', 'name': 'Bruno'},
      ],
    );
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1')],
        repository: FakeTripStaysRepository(),
        budget: budget,
      ),
    );
    await tester.pumpAndSettle();

    await openStayExpense(tester, 's1', create: true);
    final dialog = stayExpenseDialog(tester);
    expect(dialog.title, 'Hotel Kyoto');
    expect(dialog.category, 'accommodation');
    expect(dialog.date, DateTime(2027, 4, 12));
    expect(dialog.source, ('stays', 's1'));
    // 1.105.0: same choices as the expenses page, Personale included.
    if (find.byType(BudgetCreateDialog).evaluate().isNotEmpty) {
      final old = tester.widget<BudgetCreateDialog>(
        find.byType(BudgetCreateDialog),
      );
      expect(old.sharedOnly, isFalse);
      expect(find.text('Personale'), findsOneWidget);
    } else {
      // Spese v2: "Di gruppo" or "Solo mia" on the second step.
      await tester.enterText(find.byKey(const Key('spese-v2-amount')), '360');
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('spese-v2-step-next')));
      await tester.pumpAndSettle();
      expect(find.text('Di gruppo'), findsOneWidget);
      expect(find.text('Solo mia'), findsOneWidget);
    }
  });

  for (final fail in [false, true]) {
    testWidgets('after Crea spesa the new expense is linked (fail: $fail)', (
      tester,
    ) async {
      await big(tester);
      final repo = FakeTripStaysRepository()..failLink = fail;
      await tester.pumpWidget(
        staysTestApp(
          const TripHotelsPage(tripId: 't1'),
          stays: [testStay('s1')],
          repository: repo,
          budget: FakeBudgetApi(
            uid: 'anna',
            members: [
              {'uid': 'anna', 'name': 'Anna'},
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      await openStayExpense(tester, 's1', create: true);

      // As if the user completed the expense dialog.
      stayExpenseDialog(tester).onCreated!('exp-9');
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();

      if (fail) {
        expect(repo.links, isEmpty);
        expect(
          find.text(
            'La spesa è stata creata ma non è stata collegata '
            'all\'alloggio. Usa "Collega spesa esistente" per collegarla.',
          ),
          findsOneWidget,
        );
      } else {
        expect(repo.links, [('s1', 'exp-9')]);
        expect(find.text('Spesa collegata all\'alloggio.'), findsOneWidget);
      }
    });
  }

  // 1.105.0: a personal expense stays private and is not linked.
  testWidgets('Crea spesa as Personale: created, not linked', (tester) async {
    await big(tester);
    final repo = FakeTripStaysRepository();
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1')],
        repository: repo,
        budget: FakeBudgetApi(
          uid: 'anna',
          members: [
            {'uid': 'anna', 'name': 'Anna'},
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await openStayExpense(tester, 's1', create: true);
    final dialog = stayExpenseDialog(tester);
    dialog.onCreatedShared!(false);
    dialog.onCreated!('exp-p');
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(repo.links, isEmpty);
    expect(find.textContaining('Spesa personale creata'), findsOneWidget);
  });

  testWidgets('an existing shared expense can be linked later', (tester) async {
    await big(tester);
    final repo = FakeTripStaysRepository();
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1')],
        repository: repo,
        budget: FakeBudgetApi(
          uid: 'anna',
          shared: [
            FakeDoc('e-hotel', hotelExpense()),
            FakeDoc('e-gone', {
              ...hotelExpense(),
              'title': 'Annullata',
              'lifecycle': 'cancelled',
            }),
          ],
        ),
      ),
    );
    await tester.pumpAndSettle();

    await openStayExpense(tester, 's1', create: false);
    // 1.104.2: shared and personal expenses (title without 'condivisa').
    expect(find.text('Scegli una spesa'), findsOneWidget);
    expect(find.byKey(const Key('stay-pick-e-gone')), findsNothing);
    await reachKey(tester, 'stay-pick-e-hotel');
    await tester.tap(find.byKey(const Key('stay-pick-e-hotel')));
    await tester.pumpAndSettle();
    expect(repo.links, [('s1', 'e-hotel')]);
    expect(find.text('Spesa collegata all\'alloggio.'), findsOneWidget);
  });

  // 1.104.2: my personal expense, found by its source, only for me.
  testWidgets('personal expense: linked by its source, picker labels', (
    tester,
  ) async {
    await big(tester);
    final budget = FakeBudgetApi(
      uid: 'anna',
      shared: [FakeDoc('e-hotel', hotelExpense())],
      private: [
        FakeDoc('p-1', {
          ...hotelExpense(),
          'title': 'Mia',
          'source': {'section': 'stays', 'id': 's2'},
        }),
        FakeDoc('p-2', {...hotelExpense(), 'title': 'Libera'}),
      ],
    );
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1'), testStay('s2')],
        repository: FakeTripStaysRepository(),
        budget: budget,
      ),
    );
    await tester.pumpAndSettle();
    if (amaterasuModuliAllineatiEnabled) {
      // Short card (2.0.0): my personal expense is the lock icon.
      expect(
        find.descendant(
          of: find.byKey(const Key('stay-quick-expense-s2')),
          matching: find.byIcon(Icons.lock_outline_rounded),
        ),
        findsOneWidget,
      );
    } else {
      expect(find.byKey(const Key('stay-expense-personal-s2')), findsOneWidget);
      expect(find.textContaining('Spesa personale: Mia'), findsOneWidget);
    }
    await openStayExpense(tester, 's1', create: false);
    expect(find.text('Personale'), findsWidgets);
    expect(find.text('Gruppo'), findsOneWidget);
    await reachKey(tester, 'stay-pick-p-2');
    await tester.tap(find.byKey(const Key('stay-pick-p-2')));
    await tester.pumpAndSettle();
    expect(budget.privateSources, [('p-2', ('stays', 's1'))]);
  });

  testWidgets('a failed link is explained', (tester) async {
    await big(tester);
    final repo = FakeTripStaysRepository()..failLink = true;
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [testStay('s1')],
        repository: repo,
        budget: FakeBudgetApi(
          uid: 'anna',
          shared: [FakeDoc('e-hotel', hotelExpense())],
        ),
      ),
    );
    await tester.pumpAndSettle();
    await openStayExpense(tester, 's1', create: false);
    await reachKey(tester, 'stay-pick-e-hotel');
    await tester.tap(find.byKey(const Key('stay-pick-e-hotel')));
    await tester.pumpAndSettle();
    expect(repo.links, isEmpty);
    expect(find.textContaining('Impossibile salvare'), findsOneWidget);
  });

  testWidgets('linked expense shows title, amount and Vedi spesa', (
    tester,
  ) async {
    await big(tester);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          testStay('s1', expenseId: 'e-hotel'),
          testStay('s2', name: 'Altro', day: 20, expenseId: 'e-missing'),
        ],
        repository: FakeTripStaysRepository(),
        budget: FakeBudgetApi(
          uid: 'anna',
          members: [
            {'uid': 'anna', 'name': 'Anna'},
            {'uid': 'bruno', 'name': 'Bruno'},
          ],
          shared: [FakeDoc('e-hotel', hotelExpense())],
        ),
      ),
    );
    await tester.pumpAndSettle();

    if (amaterasuModuliAllineatiEnabled) {
      // Short card (2.0.0): the receipt icon. A visible expense opens its
      // details (title and amount); a missing one says so and is off.
      expect(
        find.byTooltip('Spesa collegata (non visibile per te o eliminata).'),
        findsOneWidget,
      );
      final missing = tester.widget<IconButton>(
        find.descendant(
          of: find.byKey(const Key('stay-quick-expense-s2')),
          matching: find.byType(IconButton),
        ),
      );
      expect(missing.onPressed, isNull);
      await tester.tap(find.byKey(const Key('stay-quick-expense-s1')));
      await tester.pumpAndSettle();
      expect(find.byType(BudgetExpenseDetailsDialog), findsOneWidget);
      expect(find.textContaining('Hotel Kyoto'), findsWidgets);
      return;
    }
    expect(find.textContaining('Spesa collegata: Hotel Kyoto'), findsOneWidget);
    expect(find.textContaining('360,00'), findsOneWidget);
    expect(find.byKey(const Key('stay-expense-create-s1')), findsNothing);
    expect(
      find.text('Spesa collegata (non visibile per te o eliminata).'),
      findsOneWidget,
    );

    await reachKey(tester, 'stay-expense-view-s1');
    await tester.tap(find.byKey(const Key('stay-expense-view-s1')));
    await tester.pumpAndSettle();
    expect(find.byType(BudgetExpenseDetailsDialog), findsOneWidget);
  });
}
