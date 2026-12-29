// Test della destinazione dentro i passi (ottavo giro, blocco A): se
// Google non risponde, Hikari lo dice e la destinazione scritta a mano
// diventa una destinazione "a mano" senza coordinate; e la riga "cosa
// manca" del componente dei passi sotto un "Avanti" grigio.

import 'package:amaterasutrip/core/widgets/layout/amaterasu_stepper.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/widgets/trip_destination_inline.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _DownService extends DestinationPlacesService {
  const _DownService();

  @override
  Future<List<DestinationPrediction>> search(
    String query, {
    required String languageCode,
    bool citiesOnly = false,
  }) => Future.error(Exception('down'));
}

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets('Google down: Hikari and the destination by hand', (
    tester,
  ) async {
    TripDestination? picked;
    await tester.pumpWidget(
      _app(
        TripDestinationInline(
          keyPrefix: 'place',
          service: const _DownService(),
          onPicked: (d) => picked = d,
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Lisbona');
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump();
    expect(find.textContaining('Google non risponde'), findsOneWidget);
    expect(find.byKey(const Key('place-manual')), findsOneWidget);
    await tester.tap(find.byKey(const Key('place-manual-use')));
    expect(picked?.manual, isTrue);
    expect(picked?.label, 'Lisbona');
  });

  testWidgets('stepper: what is missing under a grey Next', (tester) async {
    await tester.pumpWidget(
      _app(
        AmaterasuStepper(
          keyPrefix: 's',
          title: 'Nuovo',
          steps: const [Text('uno'), Text('due')],
          messages: const [],
          saving: false,
          onSave: () {},
          canAdvance: (_) => false,
          missingOf: (_) => 'Manca il nome del viaggio.',
        ),
      ),
    );
    expect(find.byKey(const Key('s-missing')), findsOneWidget);
    expect(find.text('Manca il nome del viaggio.'), findsOneWidget);
  });
}
