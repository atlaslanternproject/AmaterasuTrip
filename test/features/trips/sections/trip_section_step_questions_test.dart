// Giro 11, blocco M (tavola NuovoFasi): nei passi di "Nuovo …" il nome del
// blocco diventa una domanda ("Hai già prenotato?"); con l'interruttore
// spento resta il nome del blocco. Provato anche a 390 px con testo al 200%.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_steps.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_step_questions.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final it = AppLocalizationsIt();

  test('domande per i blocchi, il resto invariato', () {
    expect(
      tripSectionStepQuestion(it, it.restaurantBlockReservation),
      'Hai già prenotato?',
    );
    expect(
      tripSectionStepQuestion(it, it.restaurantBlockPlace),
      'Cerca il ristorante',
    );
    expect(tripSectionStepQuestion(it, 'Altro blocco'), 'Altro blocco');
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('passo con la domanda a 390 px, testo $scale', (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(scale)),
            child: child!,
          ),
          home: Scaffold(
            body: TripSectionEditorSteps(
              keyPrefix: 'x',
              title: 'Nuovo ristorante',
              steps: [
                TripSectionBlock(
                  title: it.restaurantBlockReservation,
                  icon: Icons.event_available_rounded,
                  children: const [Text('campo')],
                ),
                const Text('secondo passo'),
              ],
              messages: const [],
              saving: false,
              onSave: () {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final question = find.textContaining('Hai già prenotato?');
      if (amaterasuTavole210Enabled && amaterasuSectionsV2Enabled) {
        expect(question, findsWidgets);
      } else {
        expect(question, findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
