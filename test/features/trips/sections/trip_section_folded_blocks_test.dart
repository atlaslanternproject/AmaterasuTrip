// Test della modifica a tendina (blocco D, tavola Editor): dentro
// TripSectionFoldedBlocks i blocchi partono chiusi con il riepilogo e si
// aprono al tocco; fuori restano aperti come prima.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';

Widget _app(Widget child) => MaterialApp(home: Scaffold(body: child));

const _block = TripSectionBlock(
  title: 'Quando',
  icon: Icons.event_rounded,
  summary: '14 apr · 20:00',
  children: [Text('campo')],
);

void main() {
  testWidgets('in modifica il blocco parte chiuso col riepilogo', (t) async {
    await t.pumpWidget(_app(const TripSectionFoldedBlocks(child: _block)));
    expect(find.text('campo'), findsNothing);
    expect(find.text('14 apr · 20:00'), findsOneWidget);
    await t.tap(find.text('Quando'));
    await t.pumpAndSettle();
    expect(find.text('campo'), findsOneWidget);
  });

  testWidgets('senza la tendina il blocco resta aperto', (t) async {
    await t.pumpWidget(_app(_block));
    expect(find.text('campo'), findsOneWidget);
  });
}
