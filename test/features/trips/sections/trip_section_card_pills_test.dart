// Pillole nelle card (passo 6f del 15/12/2026): righe brevi come pillole,
// note e righe lunghe restano righe; pillola di stato letta col suo testo.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/common/amaterasu_pill.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_card_pills.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';

void main() {
  testWidgets('short lines are pills, the others rows', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            children: tripSectionPillsAndLines(const [
              TripSectionLine(Icons.schedule_rounded, '2 ore'),
              TripSectionLine(Icons.place_rounded, 'Kyoto'),
              TripSectionLine(
                Icons.notes_rounded,
                'Una nota molto lunga che non sta in una pillola',
              ),
            ]),
          ),
        ),
      ),
    );
    expect(find.byType(AmaterasuPill), findsNWidgets(2));
    expect(find.text('Kyoto'), findsOneWidget);
    expect(
      find.text('Una nota molto lunga che non sta in una pillola'),
      findsOneWidget,
    );
  });

  testWidgets('status pill', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AmaterasuStatusPill(
          tone: AmaterasuPillTone.good,
          text: 'Tutti hanno votato',
        ),
      ),
    );
    expect(find.text('Tutti hanno votato'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
  });
}
