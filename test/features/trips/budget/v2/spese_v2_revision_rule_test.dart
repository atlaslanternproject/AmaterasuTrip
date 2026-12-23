// Regola dei 3 giorni nell'app: dopo 3 giorni "Applica la modifica" per
// tutti; prima solo l'organizzatore vede Applica ora / Rifiuta.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_revision_rule.dart';

import '../support/fake_budget_api.dart';

void main() {
  final now = DateTime(2026, 12, 15, 12);

  Future<List<bool?>> pump(
    WidgetTester tester, {
    required int hoursAgo,
    required bool owner,
  }) async {
    final calls = <bool?>[];
    await tester.pumpWidget(
      budgetTestApp(
        SpeseV2RevisionRule(
          proposedAt: now.subtract(Duration(hours: hoursAgo)),
          now: now,
          owner: owner,
          busy: false,
          onSettle: calls.add,
        ),
      ),
    );
    return calls;
  }

  testWidgets('after 3 days anyone applies it', (tester) async {
    final calls = await pump(tester, hoursAgo: 73, owner: false);
    expect(find.textContaining('Sono passati 3 giorni'), findsOneWidget);
    await tester.tap(find.byKey(const Key('spese-v2-revision-apply')));
    expect(calls, [null]);
  });

  testWidgets('before 3 days only the organiser decides', (tester) async {
    await pump(tester, hoursAgo: 30, owner: false);
    expect(find.textContaining('tra 2 giorni'), findsOneWidget);
    expect(
      find.byKey(const Key('spese-v2-revision-owner-apply')),
      findsNothing,
    );
    final calls = await pump(tester, hoursAgo: 30, owner: true);
    await tester.tap(find.byKey(const Key('spese-v2-revision-owner-reject')));
    await tester.tap(find.byKey(const Key('spese-v2-revision-owner-apply')));
    expect(calls, [false, true]);
  });
}
