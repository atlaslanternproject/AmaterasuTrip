// Giro 14, punto 19: in "Link leggibili" Copia, Rigenera e Revoca (e
// Nuovo link, Disattiva link) hanno la stessa altezza e distanze uguali,
// a 360, 390 e 1280 px.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/links/trip_readable_link_row.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('pulsanti uguali a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: TripReadableLinkRow(
                keyPrefix: 'prova',
                url: 'https://amaterasutrip.web.app/invito/abc',
                actions: [
                  AmaterasuButton.secondary(
                    key: const Key('b2'),
                    label: 'Rigenera',
                    icon: Icons.refresh_rounded,
                    onPressed: () {},
                  ),
                  AmaterasuButton.destructive(
                    key: const Key('b3'),
                    label: 'Revoca',
                    icon: Icons.link_off_rounded,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final rects = [
        tester.getRect(find.byKey(const Key('prova-copy'))),
        tester.getRect(find.byKey(const Key('b2'))),
        tester.getRect(find.byKey(const Key('b3'))),
      ];
      for (final r in rects) {
        expect(r.height, rects.first.height);
      }
      // Equal gaps between neighbours on the same row or the next row.
      final gaps = <double>[];
      for (var i = 1; i < rects.length; i++) {
        final a = rects[i - 1], b = rects[i];
        gaps.add(
          (b.top - a.top).abs() < 1 ? b.left - a.right : b.top - a.bottom,
        );
      }
      for (final g in gaps) {
        expect(g, closeTo(8, 0.5));
      }
    });
  }
}
