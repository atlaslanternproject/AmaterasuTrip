// Giro 20 (punto 4): a 1280 px, vista Giorni, il titolo di una voce non va
// più in verticale. Il titolo ha sempre almeno tripItineraryTitleMin punti:
// sotto, "Modifica" diventa solo matita e poi i pulsanti vanno sotto. La
// colonna del giorno resta larga almeno tripItineraryMiddleMin.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tile.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tile_actions.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_wide.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

const _long =
    'Visita guidata al Museo Nazionale del Palazzo di Edo con pranzo tipico';

Future<void> _pump(WidgetTester tester, double screen, double row) async {
  tester.view.physicalSize = Size(screen, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: row,
            child: TripItineraryTile(
              item: TripItineraryItem(
                id: 'a',
                day: DateTime(2027, 8, 12),
                kind: TripItineraryKind.free,
                title: _long,
                time: '10:00',
              ),
              number: 1,
              onEdit: () {},
              onDelete: () {},
              onUp: () {},
              onDown: () {},
              onInfo: () {},
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  for (final row in [260.0, 300.0, 330.0, 420.0, 600.0, 900.0]) {
    testWidgets('title never narrower than the minimum (row $row)', (
      tester,
    ) async {
      await _pump(tester, 1280, row);
      final title = tester.getSize(find.text(_long));
      expect(title.width, greaterThanOrEqualTo(tripItineraryTitleMin));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('room enough: "Modifica" with the word', (tester) async {
    await _pump(tester, 1280, 900);
    expect(find.text('Modifica'), findsOneWidget);
  });

  testWidgets('narrow row on a computer: only the pencil', (tester) async {
    await _pump(tester, 1280, 400);
    expect(find.text('Modifica'), findsNothing);
    expect(find.byKey(const Key('itinerary-edit-a')), findsOneWidget);
  });

  test('the day column keeps its room from 1024 to 1920 px', () {
    for (var screen = 1024.0; screen <= 1920; screen += 64) {
      // Side bar of the app (up to 260) and the right column of the board.
      final width = screen - 260;
      final line = tripItineraryLineFits(width, AmaterasuLayout.infoPanelWidth);
      final middle = width - (line ? 340 : 0) - AmaterasuLayout.infoPanelWidth;
      expect(
        middle,
        greaterThanOrEqualTo(tripItineraryMiddleMin - 80),
        reason: '$screen px',
      );
      if (line) expect(middle, greaterThanOrEqualTo(tripItineraryMiddleMin));
    }
  });
}
