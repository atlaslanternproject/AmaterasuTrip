// Giro 20 (punto 8): sul computer la nota si legge tutta nel pannello a
// destra (TripSectionDetail, comune a tutte le sezioni): niente taglio a
// due righe come nelle card, e il pannello scorre.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

final _body = List.generate(
  12,
  (i) => 'Riga ${i + 1}: treno per Sintra alle 9, poi Cabo da Roca.',
).join('\n');

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('the whole text in the detail ($width px)', (tester) async {
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: Builder(
                builder: (context) => TripSectionDetail(
                  keyPrefix: 'note',
                  entry: tripNoteEntry(
                    context,
                    TripNote(
                      id: 'n1',
                      tripId: 't1',
                      createdByUid: 'o',
                      title: 'Gita a Sintra',
                      body: _body,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      final body = find.byWidgetPredicate(
        (w) => w is RichText && w.text.toPlainText().contains('Riga 12'),
      );
      expect(body, findsOneWidget);
      final text = tester.widget<RichText>(body);
      expect(text.maxLines, isNull);
      expect(text.overflow, isNot(TextOverflow.ellipsis));
      await tester.dragUntilVisible(
        body,
        find.byType(SingleChildScrollView),
        const Offset(0, -200),
      );
    });
  }
}
