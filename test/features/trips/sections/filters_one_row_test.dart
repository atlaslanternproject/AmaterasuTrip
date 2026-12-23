// Giro 11, D1 (2.0.1): Filtri a sinistra e Card / Elenco a destra sempre
// sulla stessa riga, a 360 e 390 px e con il testo ingrandito. L'ordine
// ("Priorità gruppo", "Dal primo") si sceglie solo nel pannello; con
// filtri attivi la pillola dice "Filtri · 2" e Azzera sta nel pannello.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_toolbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../screenshots/screenshot_kit.dart';
import 'support/fake_section_store.dart';

TripSectionFilterGroup _group(
  String id,
  List<String> codes,
  String chosen, {
  bool sort = false,
}) => TripSectionFilterGroup(
  id: id,
  title: id,
  options: [for (final c in codes) (c, c)],
  selected: chosen,
  onSelected: (_) {},
  isSort: sort,
);

void main() {
  setUpAll(screenshotFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final width in [360.0, 390.0]) {
    for (final scale in [1.0, 1.3, 2.0]) {
      testWidgets(
        'una riga sola ($width px, testo $scale)',
        skip: !amaterasuFiltriRigaEnabled,
        (tester) async {
          tester.view.physicalSize = Size(width, 800);
          tester.view.devicePixelRatio = 1;
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.view.reset);
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
          await tester.pumpWidget(
            sectionsTestApp(
              TripSectionToolbar(
                keyPrefix: 'bucket',
                groups: [
                  _group(
                    'sort',
                    ['Dal primo', 'Priorità gruppo'],
                    'Priorità gruppo',
                    sort: true,
                  ),
                  _group('kind', ['Tutti', 'Musei'], 'Musei'),
                  _group('state', ['Tutti', 'Prenotato'], 'Prenotato'),
                ],
                view: TripSectionView.cards,
                onView: (_) {},
                onClear: () {},
                shown: 3,
                total: 9,
              ),
              overrides: const [],
            ),
          );
          await tester.pumpAndSettle();

          final filters = find.byKey(const Key('bucket-filters'));
          final views = find.byKey(const Key('bucket-view'));
          expect(
            find.descendant(of: filters, matching: find.text('Filtri · 2')),
            findsOneWidget,
          );
          expect(find.text('Priorità gruppo'), findsNothing);
          expect(find.byKey(const Key('bucket-sort')), findsNothing);
          expect(find.byKey(const Key('bucket-filters-clear')), findsNothing);
          expect(find.byKey(const Key('bucket-filters-count')), findsNothing);
          final a = tester.getRect(filters);
          final b = tester.getRect(views);
          // Same row: the two overlap in height, Filtri on the left.
          expect(
            a.top < b.bottom && b.top < a.bottom,
            isTrue,
            reason: 'Filtri $a e Card/Elenco $b non sono sulla stessa riga',
          );
          expect(a.right, lessThanOrEqualTo(b.left));
          // "Filtri · 2" never wraps inside its pill.
          expect(a.height, lessThanOrEqualTo(b.height + 0.5));
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
