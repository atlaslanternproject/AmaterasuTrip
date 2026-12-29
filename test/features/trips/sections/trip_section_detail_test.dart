// Blocco C: la scheda di un elemento mostra immagine (o icona), nome,
// date ed etichette, TUTTE le righe e le azioni in fondo una volta sola;
// la pagina intera del telefono contiene la stessa scheda.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail_page.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

const _entry = TripSectionEntry(
  id: 'a',
  icon: Icons.flight_rounded,
  title: 'Volo Emirates',
  subtitle: 'FCO - DXB',
  highlight: '12 apr, 22:00',
  lines: [
    TripSectionLine(Icons.notes_rounded, 'Prima riga'),
    TripSectionLine(Icons.notes_rounded, 'Seconda riga'),
  ],
);

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  testWidgets('scheda: nome, date, tutte le righe, azioni in fondo', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const TripSectionDetail(
          keyPrefix: 'transport',
          entry: _entry,
          actions: [Text('Elimina')],
        ),
      ),
    );
    expect(find.text('Volo Emirates'), findsOneWidget);
    expect(find.text('12 apr, 22:00'), findsOneWidget);
    expect(find.text('Prima riga'), findsOneWidget);
    expect(find.text('Seconda riga'), findsOneWidget);
    expect(find.byKey(const Key('transport-detail-actions')), findsOneWidget);
    expect(find.text('Elimina'), findsOneWidget);
  });

  testWidgets('telefono: la stessa scheda a pagina intera', (tester) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => openTripSectionDetail(
              context,
              keyPrefix: 'transport',
              entry: _entry,
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('transport-detail-page')), findsOneWidget);
    expect(find.byKey(const Key('transport-detail-a')), findsOneWidget);
  });

  testWidgets(
    'giro 20 S49: without a photo the panel can skip the box',
    (tester) async {
      await tester.pumpWidget(
        _app(
          const TripSectionDetail(
            keyPrefix: 'bucket',
            entry: _entry,
            photoBox: false,
          ),
        ),
      );
      expect(find.byType(AmaterasuInfoPlaceholder), findsNothing);
      expect(find.text('Volo Emirates'), findsOneWidget);
      await tester.pumpWidget(
        _app(const TripSectionDetail(keyPrefix: 'bucket', entry: _entry)),
      );
      expect(find.byType(AmaterasuInfoPlaceholder), findsOneWidget);
    },
    skip: !amaterasuInfoPanelV2Enabled,
  );
}
