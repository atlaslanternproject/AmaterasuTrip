// Giro 14, punto 21: nella vista Elenco lo stato ("Da confermare") si legge
// sempre intero; se manca spazio si accorcia la data o la zona, non lo
// stato. A 360, 390 e 1280 px.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../../../screenshots/screenshot_kit.dart';

void main() {
  setUpAll(screenshotFonts);
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('stato intero a $width px', (tester) async {
      tester.view.physicalSize = Size(width, 600);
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
              child: TripSectionListRow(
                keyPrefix: 'stay',
                id: 's1',
                leading: const Icon(Icons.hotel_rounded),
                title: 'Ryokan Sakura nel quartiere di Gion',
                subtitle:
                    '12 – 16 apr · 4 notti · Higashiyama, Kyoto, Giappone '
                    'centrale vicino al fiume',
                status: ('Da confermare', Colors.orange),
                onOpen: () {},
              ),
            ),
          ),
        ),
      );
      final status = find.textContaining('Da confermare');
      expect(status, findsOneWidget);
      final p = tester.renderObject<RenderParagraph>(status);
      expect(p.didExceedMaxLines, isFalse);
      expect(p.text.toPlainText(), contains('Da confermare'));
    });
  }
}
