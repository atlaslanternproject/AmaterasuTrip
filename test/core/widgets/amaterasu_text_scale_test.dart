// Test di accessibilità: i componenti comuni (sezione vuota, riquadro di
// errore, conferma, avviso breve, pillole) non fanno uscire il testo con
// il testo ingrandito al 130% e al 200%, su telefono stretto.

import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(double scale, Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  builder: (context, app) => MediaQuery(
    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
    child: app!,
  ),
  home: Scaffold(body: child),
);

void main() {
  for (final scale in [1.3, 2.0]) {
    testWidgets('componenti comuni al ${(scale * 100).round()}%', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _wrap(
          scale,
          ListView(
            children: [
              const AmaterasuErrorBox(
                message:
                    'Salvataggio non riuscito: controlla la connessione e '
                    'riprova tra qualche istante.',
                code: 'unavailable',
              ),
              AmaterasuStatusPill.tone(
                label: 'Da prenotare entro il 12 aprile',
                tone: AmaterasuStatusTone.warning,
                icon: Icons.schedule,
              ),
              SizedBox(
                height: 500,
                child: TripSectionEmpty(
                  keyPrefix: 'x',
                  icon: Icons.hotel,
                  text: 'Nessun alloggio: aggiungi il primo con il pulsante.',
                  addLabel: 'Aggiungi alloggio',
                  onAdd: () {},
                ),
              ),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('conferma al ${(scale * 100).round()}%', (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _wrap(
          scale,
          Builder(
            builder: (context) => TextButton(
              onPressed: () => confirmAmaterasuAction(
                context,
                title: 'Eliminare questo alloggio?',
                body: 'Verrà tolto per tutti i viaggiatori del viaggio.',
                confirmLabel: 'Elimina',
                destructive: true,
              ),
              child: const Text('apri'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('apri'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Elimina'), findsOneWidget);
    });
  }
}
