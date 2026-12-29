// Giro 20 (punto 9): gli orari dell'Itinerario. "2130" e "9:5" diventano
// 21:30 e 09:05; un'ora impossibile non sparisce in silenzio ma dà un
// errore sotto il campo e non si salva; la fine senza inizio o prima
// dell'inizio dà un errore. L'errore sparisce appena si corregge.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_time_text.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_editor.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class _Run {
  TripItineraryItem? saved;
  bool closed = false;
}

Future<_Run> _open(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final run = _Run();
  final day = DateTime(2027, 8, 12);
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () async {
              run.saved = await editTripItineraryItem(
                context,
                item: TripItineraryItem(
                  id: 'a',
                  day: day,
                  kind: TripItineraryKind.free,
                  title: 'Fado',
                ),
                days: [day],
              );
              run.closed = true;
            },
            child: const Text('apri'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('apri'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Quando'));
  await tester.pumpAndSettle();
  return run;
}

Future<void> _times(WidgetTester tester, String start, String end) async {
  await tester.enterText(find.byKey(const Key('itinerary-edit-time')), start);
  await tester.enterText(find.byKey(const Key('itinerary-edit-end')), end);
}

Future<void> _save(WidgetTester tester) async {
  final save = find.byKey(const Key('itinerary-edit-save'));
  await tester.ensureVisible(save);
  await tester.tap(save);
  await tester.pumpAndSettle();
}

void main() {
  test('written times, clear or not', () {
    String? v(String t) => switch (AmaterasuTimeText.of(t)) {
      AmaterasuTimeOk(:final value) => value,
      AmaterasuTimeEmpty() => '',
      AmaterasuTimeBad() => null,
    };
    expect(v('2130'), '21:30');
    expect(v('9:5'), '09:05');
    expect(v('930'), '09:30');
    expect(v('21.30'), '21:30');
    expect(v('9'), '09:00');
    expect(v(''), '');
    expect(v('2560'), isNull);
    expect(v('24:00'), isNull);
    expect(v('mezzogiorno'), isNull);
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      '"2130" and "2245" saved as 21:30 and 22:45 ($width px)',
      (tester) async {
        final run = await _open(tester, width);
        await _times(tester, '2130', '2245');
        await _save(tester);
        expect(run.saved?.time, '21:30');
        expect(run.saved?.endTime, '22:45');
      },
      skip: !amaterasuOreScritteEnabled,
    );

    testWidgets(
      'a wrong time: error under the field, not saved ($width px)',
      (tester) async {
        final run = await _open(tester, width);
        await _times(tester, '2560', '');
        await _save(tester);
        expect(run.closed, isFalse);
        expect(find.text("Scrivi l'ora come 21:30."), findsOneWidget);
        // Fixed: the error goes away at once.
        await tester.enterText(
          find.byKey(const Key('itinerary-edit-time')),
          '21:30',
        );
        await tester.pump();
        expect(find.text("Scrivi l'ora come 21:30."), findsNothing);
      },
      skip: !amaterasuOreScritteEnabled,
    );
  }

  testWidgets(
    'end without start, end before start: errors',
    (tester) async {
      final run = await _open(tester, 390);
      await _times(tester, '', '10:00');
      await _save(tester);
      expect(find.text("Scrivi anche l'ora di inizio."), findsOneWidget);
      await _times(tester, '11:00', '10:00');
      await _save(tester);
      expect(find.text("La fine è prima dell'inizio."), findsOneWidget);
      expect(run.closed, isFalse);
    },
    skip: !amaterasuOreScritteEnabled,
  );
}
