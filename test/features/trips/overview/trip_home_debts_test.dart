// Test dei debiti aperti della Home del viaggio (1.101.0): il calcolo
// estratto dal riepilogo del budget (rimborsi confermati tolti, in attesa
// separati, solo spese pagate) e gli stessi importi nel riquadro della home
// e nel riepilogo dei conti del budget, con gli stessi dati.

import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_user_settlement_summary.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_debts_tile.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../support/soldi_v2.dart';

import '../budget/support/fake_budget_api.dart';

/// Paid by [payer], split in equal [shares] (minor units).
FakeDoc paid(String id, String payer, Map<String, int> shares) {
  final total = shares.values.fold(0, (a, b) => a + b);
  return FakeDoc(id, {
    'title': id,
    'category': 'food',
    'snapshot': {
      'status': 'paid',
      'total': {'currency': 'EUR', 'minorUnits': total},
      'shares': {
        for (final s in shares.entries)
          s.key: {'currency': 'EUR', 'minorUnits': s.value},
      },
      'advances': {
        payer: {'currency': 'EUR', 'minorUnits': total},
      },
    },
  });
}

FakeDoc refund(
  String id,
  String debtor,
  String creditor,
  int cents,
  String s,
) => FakeDoc(id, {
  'debtorUid': debtor,
  'creditorUid': creditor,
  'minorUnits': cents,
  'status': s,
});

FakeBudgetApi api() => FakeBudgetApi(
  uid: 'A',
  members: const [
    {'uid': 'A', 'name': 'Yato'},
    {'uid': 'B', 'name': 'Hiyori'},
    {'uid': 'C', 'name': 'Yukine'},
  ],
  shared: [
    paid('e1', 'B', {'A': 3000, 'B': 3000}),
    paid('e2', 'A', {'A': 1000, 'C': 2500}),
  ],
  refunds: {
    'e1': [
      refund('r1', 'A', 'B', 1000, 'confirmed'),
      refund('r2', 'A', 'B', 500, 'pending'),
    ],
  },
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('balances: confirmed refunds removed, pending kept apart', () {
    final a = api();
    final b = BudgetUserBalances.compute(
      expenses: {for (final d in a.shared) d.id: d.data()},
      refunds: {
        for (final e in a.refunds.entries)
          e.key: [for (final d in e.value) d.data()],
      },
      uid: 'A',
    );
    expect(b.outgoing, {
      'EUR': {'B': 2000},
    });
    expect(b.outgoingPending, {
      'EUR': {'B': 500},
    });
    expect(b.incoming, {
      'EUR': {'C': 2500},
    });
  });

  testWidgets('home tile and budget summary show the same amounts', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final fake = api();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [tripStaysBudgetApiProvider('t1').overrideWithValue(fake)],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ListView(
              children: [
                const TripHomeDebtsTile(tripId: 't1', after: false),
                BudgetUserSettlementSummary(api: fake, displayCurrency: 'EUR'),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Devi a Hiyori'), findsOneWidget);
    expect(find.text('Yukine ti deve'), findsOneWidget);
    // Each amount appears in the home and in the budget summary.
    expect(
      find.textContaining(soldi('20,00', '20${nb}€')),
      findsAtLeastNWidgets(2),
    );
    expect(
      find.textContaining(soldi('25,00', '25${nb}€')),
      findsAtLeastNWidgets(2),
    );
  });
}
