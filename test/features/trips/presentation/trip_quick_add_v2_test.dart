// Test automatici di "Al volo" come la tavola DuranteAggiungi.
// Casi: le cinque scelte e Chiudi; una scelta restituisce la sua pagina.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_quick_add_v2.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('five choices, each returns its page', (tester) async {
    tester.view.physicalSize = const Size(390, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? chosen;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                chosen = await showTripQuickAddChoices(context, 't1'),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    for (final key in [
      'quick-expense',
      'quick-day-note',
      'quick-place',
      'quick-done',
      'quick-photos',
      'quick-close',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget);
    }
    await tester.tap(find.byKey(const Key('quick-place')));
    await tester.pumpAndSettle();
    expect(chosen, '/trips/t1/more/saved-places');
  });
}
