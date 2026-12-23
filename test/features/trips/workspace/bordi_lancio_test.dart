// Nono giro, blocco D: cose che uscivano dai bordi. La data del viaggio
// nella barra laterale va su due righe e non si taglia; la riga dei giorni
// sfuma sul lato dove c'è altro da scorrere (la pillola al bordo non sembra
// tagliata). Gira solo con l'anteprima accesa.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_horizontal_strip.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_side_bar_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  testWidgets('side bar dates on two lines, not cut', (tester) async {
    final trip = Trip(
      id: 't1',
      name: 'Giappone 2027',
      destination: 'Tokyo',
      startDate: DateTime(2027, 8, 13),
      endDate: DateTime(2027, 9, 5),
      currency: 'EUR',
      ownerUid: 'yato',
      status: TripStatus.active,
      createdAt: null,
      updatedAt: null,
    );
    await tester.pumpWidget(
      _app(
        SizedBox(
          width: 240,
          child: TripSideBarTripPicker(trip: trip, onTap: () {}),
        ),
      ),
    );
    final dates = find.textContaining('–');
    expect(dates, findsOneWidget);
    final text = tester.widget<Text>(dates);
    expect(text.maxLines, 2);
    expect(text.data, contains('\n'));
  }, skip: !amaterasuPreview);

  testWidgets('day strip fades on the side with more days', (tester) async {
    await tester.pumpWidget(
      _app(
        SizedBox(
          width: 400,
          child: AmaterasuHorizontalStrip(
            keyPrefix: 'd',
            height: 48,
            children: [
              for (var i = 0; i < 20; i++)
                SizedBox(width: 90, child: Text('Giorno $i')),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('d-strip-fade')), findsOneWidget);
  }, skip: !amaterasuPreview);
}
