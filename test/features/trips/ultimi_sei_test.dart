// Giro 11, blocco F (gli ultimi 6 punti di TEST-NOVITA-ACCESE.md): card al
// massimo in 2 colonne, "Numero" leggibile nell'Audit Trail, spesa
// collegata con icona e testo (riga Dettagli, anche al 200%), gruppo "Fuori dalle date del viaggio" nella
// Linea, "Il check-in apre il …" e l'avviso che lascia passare il tocco.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_actions.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_line.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_extras_lines.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_booking_status.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_compact.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_quick_button.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_readable.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../screenshots/screenshot_kit.dart';
import 'itinerary/support/itinerary_fixtures.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  final l10n = AppLocalizationsIt();

  test('F1: the cards never ask for a third column', () {
    expect(AmaterasuLayout.cardColumnsMin(400), 1);
    expect(AmaterasuLayout.cardColumnsMin(800), 2);
    expect(AmaterasuLayout.cardColumnsMin(AmaterasuLayout.wideMaxWidth), 2);
    expect(AmaterasuLayout.cardColumnsMin(5000), 2);
  });

  test('F2: the change of "number" has a readable name', () {
    final line = tripAuditChangeLine(
      l10n,
      (field: 'number', before: 'QR 132', after: 'QR 133'),
      nameOf: (uid) => uid,
      dateOf: (d) => '',
    );
    expect(
      line,
      amaterasuUltimiSeiEnabled ? 'Numero: da QR 132 a QR 133' : null,
    );
  });

  for (final scale in [1.0, 1.3, 2.0]) {
    testWidgets('F3: the linked expense in words at 390 px, text x$scale', (
      tester,
    ) async {
      await screenshotFonts();
      tester.view.physicalSize = const Size(390, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Widget icon() => TripSectionQuickButton(
        icon: Icons.map_rounded,
        tooltip: 'x',
        onPressed: () {},
      );
      await tester.pumpWidget(
        _app(
          MediaQuery(
            data: MediaQueryData(
              size: const Size(390, 800),
              textScaler: TextScaler.linear(scale),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TripSectionDetailsRow(
                keyPrefix: 'transport',
                entry: const TripSectionEntry(
                  id: 'a',
                  icon: Icons.flight_rounded,
                  title: 'Volo per Tokyo',
                  subtitle: '12 apr',
                ),
                // Map, expense, itinerary, edit and menu, as on a flight.
                actions: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [icon(), icon(), icon(), icon(), icon()],
                ),
                expenseLinked: true,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(
        find.descendant(
          of: find.byKey(const Key('transport-expense-linked-a')),
          matching: find.text('Spesa collegata'),
        ),
        findsOneWidget,
      );
    });
  }

  testWidgets('F4: Linea lists the items outside the trip dates', (
    tester,
  ) async {
    final days = [itineraryDay(0), itineraryDay(1)];
    await tester.pumpWidget(
      _app(
        TripItineraryLine(
          all: [entry('a', 0, 'Dentro'), entry('z', 5, 'Fuori dal viaggio')],
          days: days,
          sleepOf: (_) => null,
          onOpenDay: (_) {},
          actions: TripItineraryActions(
            onEdit: (_) {},
            onDelete: (_) {},
            units: 'km',
            canDelete: (_) => true,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final shown = amaterasuUltimiSeiEnabled ? findsOneWidget : findsNothing;
    expect(find.text('Fuori dalle date del viaggio'), shown);
    expect(find.text('Fuori dal viaggio'), shown);
  });

  test('F5: a future check-in reads "Il check-in apre il …"', () {
    final flight = TripTransport(
      id: 'f',
      tripId: 't1',
      createdByUid: 'anna',
      type: TripTransportType.flight,
      status: TripBookingStatus.booked,
      departureDate: DateTime(2027, 4, 12),
      departureTime: '10:00',
    );
    final lines = tripTransportExtraLines(
      l10n,
      flight,
      now: DateTime(2027, 4, 1),
      layover: null,
      nameOf: (uid) => uid,
    );
    final text = lines
        .firstWhere((l) => l.key == const Key('transport-checkin-f'))
        .text;
    expect(
      text.startsWith('Il check-in apre il '),
      amaterasuUltimiSeiEnabled,
      reason: text,
    );
  });

  testWidgets('F6: a tap on the toast closes it and reaches the page', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => SizedBox.expand(
            child: TextButton(
              key: const Key('below'),
              onPressed: () {
                taps++;
                showAmaterasuToast(context, 'Salvato');
              },
              child: const Text('sotto'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('below')));
    await tester.pump();
    final card = find.byKey(const Key('amaterasu-toast'));
    expect(card, findsOneWidget);
    // A tap right on the card.
    await tester.tapAt(tester.getCenter(card));
    await tester.pump();
    expect(taps, amaterasuUltimiSeiEnabled ? 2 : 1);
    await tester.pump(const Duration(seconds: 11));
    hideAmaterasuToast();
    await tester.pump();
  });
}
