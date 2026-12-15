// Test dell'Audit Trail per giorno (blocco F): nuovo giorno tra le voci e
// etichette Oggi / Ieri / data.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_data.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_v2.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

TripAuditEntry _e(DateTime at) => TripAuditEntry(
  id: '$at',
  section: 'notes',
  itemId: 'x',
  itemName: 'x',
  action: 'create',
  at: at,
  changes: const [],
);

void main() {
  test('nuovo giorno', () {
    final l = [
      _e(DateTime(2027, 4, 12, 10)),
      _e(DateTime(2027, 4, 12, 8)),
      _e(DateTime(2027, 4, 11, 21)),
    ];
    expect(
      [for (var n = 0; n < 3; n++) tripAuditNewDay(l, n)],
      [true, false, true],
    );
  });

  testWidgets('Oggi e Ieri', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox();
          },
        ),
      ),
    );
    final now = DateTime(2027, 4, 12, 12);
    expect(tripAuditDayLabel(ctx, DateTime(2027, 4, 12, 9), now: now), 'Oggi');
    expect(tripAuditDayLabel(ctx, DateTime(2027, 4, 11, 9), now: now), 'Ieri');
  });
}
