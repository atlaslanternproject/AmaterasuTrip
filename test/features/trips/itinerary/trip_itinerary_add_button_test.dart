// Test del pulsante comune "Aggiungi all'itinerario" (1.107.0): icona per
// aggiungere, "Già nell'itinerario" quando l'elemento c'è già, stessa
// scelta nella finestra Info (pulsante con testo).

import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_add_button.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';

Future<void> open(WidgetTester tester, Set<String> linked) => tester.pumpWidget(
  ProviderScope(
    overrides: [
      tripItineraryLinkedProvider(
        't1',
      ).overrideWith((ref) => Stream.value(linked)),
    ],
    child: MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: Column(
          children: [
            TripItineraryAddButton(
              tripId: 't1',
              section: TripSearchSection.stays,
              refId: 's1',
              buttonKey: Key('stay-quick-itinerary-s1'),
            ),
            TripItineraryAddButton(
              tripId: 't1',
              section: TripSearchSection.stays,
              refId: 's1',
              labeled: true,
            ),
          ],
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('not in the itinerary: add', (tester) async {
    await open(tester, {});
    await tester.pumpAndSettle();
    expect(find.byTooltip("Aggiungi all'itinerario"), findsOneWidget);
    expect(find.byKey(const Key('itinerary-info-add-s1')), findsOneWidget);
  });

  testWidgets('already there: "Già nell\'itinerario"', (tester) async {
    await open(tester, {'stays/s1'});
    await tester.pumpAndSettle();
    expect(find.byTooltip("Già nell'itinerario"), findsOneWidget);
    // Giro 20 (S23): a state, not a button.
    expect(
      find.byKey(const Key('itinerary-info-open-s1')),
      amaterasuPuntiMinoriEnabled ? findsNothing : findsOneWidget,
    );
    if (amaterasuPuntiMinoriEnabled) {
      expect(find.byKey(const Key('itinerary-info-status-s1')), findsOneWidget);
      expect(find.byType(AmaterasuButton), findsNothing);
    }
    expect(find.text("Già nell'itinerario"), findsOneWidget);
  });
}
