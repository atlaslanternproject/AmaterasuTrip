// Giro 14, punto 17: un solo stato vuoto. Sotto un contenuto fisso (es.
// "Importa" della Checklist) Hikari sta al centro dello spazio rimasto,
// come altrove; Alloggi usa lo stesso componente, senza riquadro.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/layout/amaterasu_list_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_empty.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget home) => ProviderScope(
  child: MaterialApp(
    locale: const Locale('it'),
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  ),
);

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('Hikari al centro sotto il contenuto a $width px', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(
          AmaterasuListPage<int>(
            header: const SizedBox(height: 60),
            items: const AsyncValue.data([]),
            errorText: 'x',
            emptyLead: const SizedBox(key: Key('lead'), height: 80),
            empty: TripSectionEmpty(
              keyPrefix: 'prova',
              icon: Icons.check,
              text: 'Niente qui',
              addLabel: 'Aggiungi',
              onAdd: () {},
              inline: true,
            ),
            body: (_) => const SizedBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final lead = tester.getRect(find.byKey(const Key('lead')));
      final empty = tester.getRect(find.byKey(const Key('prova-empty')));
      final page = tester.getRect(
        find.byKey(const Key('list-page-empty-lead')),
      );
      final middle = (lead.bottom + page.bottom) / 2;
      expect(empty.top, greaterThan(lead.bottom));
      expect((empty.center.dy - middle).abs(), lessThan(2));
    });

    testWidgets('Alloggi vuoto senza riquadro a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _app(Scaffold(body: TripStaysEmpty(onAdd: () {}))),
      );
      await tester.pumpAndSettle();
      expect(find.byType(TripSectionEmpty), findsOneWidget);
      expect(find.byKey(const Key('stays-empty')), findsOneWidget);
      final boxes = find.ancestor(
        of: find.byKey(const Key('stays-empty')),
        matching: find.byWidgetPredicate(
          (w) => w is Container && w.decoration is BoxDecoration,
        ),
      );
      expect(boxes, findsNothing);
    });
  }
}
