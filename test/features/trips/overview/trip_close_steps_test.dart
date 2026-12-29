// Test di "Chiudi il viaggio" come la tavola DopoChiusura: quattro passi,
// la spunta conta "N di 4" e resta sul dispositivo.

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_close_steps_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'trip_home_phase_test.dart' show trip;

void main() {
  testWidgets('four steps, ticks are counted and kept', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripCloseStepsPage(trip: trip, now: DateTime(2027, 4, 22)),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('0 di 4'), findsOneWidget);
    // Giro 20 (D35): always "Conti", never "Conti chiusi".
    expect(
      find.text('Conti chiusi'),
      amaterasuPuntiMinoriEnabled ? findsNothing : findsOneWidget,
    );
    expect(find.textContaining('tornato da 3 giorni'), findsOneWidget);
    await tester.tap(find.byKey(const Key('trip-close-report-done')));
    await tester.pumpAndSettle();
    expect(find.text('1 di 4'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('amaterasu-trip-close-t1'), ['report']);
  });
}
