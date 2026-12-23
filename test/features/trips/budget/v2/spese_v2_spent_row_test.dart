// Test della riga "Hai speso X · gruppo Y" (terzo giro, blocco E): mostra
// solo i numeri del server; senza riepilogo o con un errore non compare.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_spent_row.dart';
import '../../../../support/soldi_v2.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> _open(
  WidgetTester tester,
  Stream<Map<String, dynamic>?> Function() summary,
) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: Scaffold(body: SpeseV2SpentRow(summary: summary)),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('i numeri del server', (tester) async {
    await _open(
      tester,
      () => Stream.value({
        'currency': 'EUR',
        'mineMinor': 108000,
        'groupMinor': 324000,
        'missingFx': 0,
      }),
    );
    final text = tester
        .widget<Text>(
          find
              .descendant(
                of: find.byKey(const Key('spese-spent-row')),
                matching: find.byType(Text),
              )
              .first,
        )
        .data!;
    expect(text, startsWith('Hai speso'));
    expect(text, contains(soldi('1080,00', '1.080$nb€')));
    expect(text, contains(soldi('3240,00', '3.240$nb€')));
    expect(find.textContaining('manca il cambio'), findsNothing);
  });

  testWidgets('spese senza cambio: una riga che lo dice', (tester) async {
    await _open(
      tester,
      () => Stream.value({
        'currency': 'EUR',
        'mineMinor': 1000,
        'groupMinor': 2000,
        'missingFx': 2,
      }),
    );
    expect(find.textContaining('2 spese non ancora contate'), findsOneWidget);
  });

  testWidgets('senza riepilogo o con errore non compare', (tester) async {
    await _open(tester, () => Stream.value(null));
    expect(find.byKey(const Key('spese-spent-row')), findsNothing);
    await _open(tester, () => Stream.error(StateError('permission-denied')));
    expect(find.byKey(const Key('spese-spent-row')), findsNothing);
    await _open(tester, () => Stream.value({'currency': 'EUR'}));
    expect(find.byKey(const Key('spese-spent-row')), findsNothing);
  });
}
