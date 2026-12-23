// Ottavo giro, blocco K2: la riga comune dei giorni. Le pillole mostrano la
// data ("mer 18 ago"), "Tutti" resta per primo e senza date si legge
// "Giorno 1", mai solo il numero.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_day_pills.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: Scaffold(body: child),
);

void main() {
  setUpAll(() => initializeDateFormatting('it'));

  final days = [DateTime(2027, 8, 17), DateTime(2027, 8, 18)];

  testWidgets('dated pills with "Tutti" first', (tester) async {
    DateTime? picked = DateTime(2000);
    await tester.pumpWidget(
      _app(
        TripDayPills(
          keyPrefix: 'p',
          days: days,
          selected: days[1],
          allLabel: 'Tutti',
          onSelected: (d) => picked = d,
        ),
      ),
    );
    expect(find.text('Tutti'), findsOneWidget);
    expect(find.text('mer 18 ago'), findsOneWidget);
    await tester.tap(find.byKey(const Key('p-all')));
    expect(picked, isNull);
  });

  testWidgets('without dates: "Giorno 1"', (tester) async {
    await tester.pumpWidget(
      _app(
        TripDayPills(
          keyPrefix: 'p',
          days: days,
          selected: null,
          dated: false,
          onSelected: (_) {},
        ),
      ),
    );
    expect(find.text('Giorno 1'), findsOneWidget);
    expect(find.text('1'), findsNothing);
  });
}
