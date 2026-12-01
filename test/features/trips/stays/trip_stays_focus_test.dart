// Test di COERENZA D1 (1.92.0): aperti da Cerca o dalla Mappa, gli alloggi
// raggiungono l'alloggio segnato, lo evidenziano e poi dimenticano il segno
// (stesso meccanismo delle sezioni nuove).

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_trip_stays.dart';

/// Marked once, as Cerca does before opening the page.
class _Marked extends TripSectionFocus {
  static bool _done = false;

  @override
  String? build() {
    if (_done) return null;
    _done = true;
    return 's1';
  }
}

void main() {
  testWidgets('the marked stay is reached and highlighted', (tester) async {
    tester.view.physicalSize = const Size(1000, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      staysTestApp(
        const TripHotelsPage(tripId: 't1'),
        stays: [
          for (var i = 0; i < 10; i++)
            testStay('s$i', name: 'Hotel $i', day: 1 + i, nights: 1),
        ],
        repository: FakeTripStaysRepository(),
        extra: [tripSectionFocusProvider.overrideWith(_Marked.new)],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final lit = find.byWidgetPredicate(
      (w) =>
          w is DecoratedBox &&
          w.position == DecorationPosition.foreground &&
          (w.decoration as BoxDecoration).border ==
              Border.all(color: AmaterasuColors.primary, width: 2),
    );
    expect(lit, findsOneWidget);
    expect(
      find.descendant(of: lit, matching: find.text('Hotel 1')),
      findsWidgets,
    );
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(seconds: 2));
    }
    await tester.pumpAndSettle();
    expect(lit, findsNothing);
  });
}
