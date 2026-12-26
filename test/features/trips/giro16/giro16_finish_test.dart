// Giro 16 (punti 5-8): pagine vuote tutte uguali (Hikari 144, niente
// titolo in Alloggi), "Nuova spesa" nella cornice comune dei "Nuovo", la
// pagina /vedi/ senza il nome ripetuto e l'Elenco degli Alloggi senza
// puntini doppi quando la riga si accorcia.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_new_dialog.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_create.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/view/trip_view_lines.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_empty.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../screenshots/screenshot_kit.dart' show screenshotFonts;

class _Api implements BudgetApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _pump(WidgetTester tester, Widget child, double w) async {
  tester.view.physicalSize = Size(w, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(screenshotFonts);

  testWidgets('empty pages: Hikari 144 also under other content', (
    tester,
  ) async {
    await _pump(
      tester,
      TripSectionEmpty(
        keyPrefix: 'notes',
        icon: Icons.notes_rounded,
        text: 'Nessuna nota',
        addLabel: 'Aggiungi',
        onAdd: () {},
        inline: true,
      ),
      360,
    );
    final hikari = tester.widget<AmaterasuMascot>(
      find.byKey(const Key('notes-empty-hikari')),
    );
    expect(hikari.size, 144);
  }, skip: !(amaterasuMascotEnabled && amaterasuPiccoliEnabled));

  testWidgets('Alloggi empty: only the text, no bold title', (tester) async {
    await _pump(tester, TripStaysEmpty(onAdd: () {}), 390);
    final bold = find.byWidgetPredicate(
      (w) => w is Text && w.style?.fontWeight == FontWeight.w700,
    );
    expect(
      find.descendant(of: find.byKey(const Key('stays-empty')), matching: bold),
      findsNothing,
    );
  });

  test('Nuova spesa uses the common frame of the "Nuovo" popups', () {
    final dialog = speseV2CreateDialog(api: _Api(), currency: 'EUR');
    if (amaterasuSpeseV2Enabled) expect(dialog, isA<AmaterasuNewDialog>());
  });

  test('/vedi/ itinerary: day, time and place, never the name twice', () {
    final rows = tripViewItinerary([
      {
        'title': 'Ristorante di prova',
        'day': '2027-01-04',
        'placeName': 'Ristorante di prova',
      },
      {
        'title': 'Fushimi Inari',
        'day': '2027-01-05',
        'time': '09:00',
        'placeName': 'Kyoto',
      },
    ], 'it', now: DateTime(2026, 12, 26));
    expect(rows[0].subtitle, isNot(contains('Ristorante')));
    expect(rows[0].subtitle, contains('4'));
    expect(rows[1].subtitle, contains('09:00'));
    expect(rows[1].subtitle, contains('Kyoto'));
  });

  for (final w in [360.0, 390.0, 1280.0]) {
    testWidgets('list row: the city goes with its dot, never "· … ·" ($w)', (
      tester,
    ) async {
      await _pump(
        tester,
        Center(
          child: SizedBox(
            width: w == 1280 ? 420 : w - 32,
            child: TripSectionListRow(
              keyPrefix: 'stay',
              id: 's1',
              leading: const Icon(Icons.hotel_rounded),
              title: 'Ryokan',
              subtitle:
                  '12 – 17 apr · 5 notti · Shinjuku Sanchome lunghissimo vicino',
              status: ('Da confermare', Colors.amber),
              onOpen: () {},
            ),
          ),
        ),
        w,
      );
      final line = tester
          .widget<Text>(find.byKey(const Key('stay-listrow-sub-s1')))
          .data!;
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byKey(const Key('stay-listrow-sub-s1')),
      );
      expect(paragraph.didExceedMaxLines, isFalse, reason: line);
      expect(line.endsWith('·'), isFalse);
      expect(line, startsWith('12 – 17 apr · 5 notti'));
      expect(find.text(' · Da confermare'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
